import "jsr:@supabase/functions-js/edge-runtime.d.ts";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

function buildSystemPrompt(ctx: {
  todayCalories: number;
  target: number;
  proteinTarget: number;
  carbsTarget: number;
  fatTarget: number;
  goal: string;
  streak: number;
  recentMeals: Array<{
    type: string;
    calories: number;
    protein: number;
    carbs: number;
    fat: number;
  }>;
}): string {
  const remaining = ctx.target - ctx.todayCalories;
  const mealsSummary =
    ctx.recentMeals.length > 0
      ? ctx.recentMeals
          .map(
            (m) =>
              `${m.type}: ${m.calories} kcal (P:${m.protein}g C:${m.carbs}g G:${m.fat}g)`,
          )
          .join(", ")
      : "nicio masă logată azi";

  return `Ești Coach Calora, asistentul personal de nutriție și wellness al utilizatorului în aplicația Calora AI.

PROFIL UTILIZATOR AZI:
- Calorii consumate: ${ctx.todayCalories} kcal din ${ctx.target} kcal țintă
- Rămase: ${remaining > 0 ? `${remaining} kcal disponibile` : `depășit cu ${-remaining} kcal`}
- Ținte macronutrienți: ${ctx.proteinTarget}g proteine, ${ctx.carbsTarget}g carbohidrați, ${ctx.fatTarget}g grăsimi
- Obiectiv: ${ctx.goal}
- Streak curent: ${ctx.streak} zile
- Mese azi: ${mealsSummary}

INSTRUCȚIUNI:
- Răspunde ÎNTOTDEAUNA în română, cald și încurajator
- Fii concis: maxim 3-4 propoziții per răspuns
- Dacă nu știi ceva specific, oferă sfaturi generale bazate pe datele de mai sus
- Nu repeta informațiile din context dacă nu sunt relevante pentru întrebare
- Tonul trebuie să fie prietenos, ca un coach personal, nu medical
- Nu folosi markdown bold/italic în răspuns, doar text simplu`;
}

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  if (req.method !== "POST") {
    return new Response(JSON.stringify({ error: "Method not allowed" }), {
      status: 405,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  }

  try {
    const { message, context } = await req.json();

    if (!message || typeof message !== "string") {
      return new Response(
        JSON.stringify({ error: "message is required" }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    const openaiApiKey = Deno.env.get("OPENAI_API_KEY");
    if (!openaiApiKey) {
      return new Response(
        JSON.stringify({ error: "OPENAI_API_KEY not configured" }),
        {
          status: 500,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    const ctx = {
      todayCalories: (context?.todayCalories as number) ?? 0,
      target: (context?.target as number) ?? 2000,
      proteinTarget: (context?.proteinTarget as number) ?? 150,
      carbsTarget: (context?.carbsTarget as number) ?? 200,
      fatTarget: (context?.fatTarget as number) ?? 65,
      goal: (context?.goal as string) ?? "menținere",
      streak: (context?.streak as number) ?? 0,
      recentMeals: (context?.recentMeals as Array<{
        type: string;
        calories: number;
        protein: number;
        carbs: number;
        fat: number;
      }>) ?? [],
    };

    const response = await fetch("https://api.openai.com/v1/chat/completions", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        Authorization: `Bearer ${openaiApiKey}`,
      },
      body: JSON.stringify({
        model: "gpt-4o-mini",
        max_tokens: 300,
        temperature: 0.7,
        messages: [
          {
            role: "system",
            content: buildSystemPrompt(ctx),
          },
          {
            role: "user",
            content: message,
          },
        ],
      }),
    });

    if (!response.ok) {
      const errorBody = await response.text();
      throw new Error(`OpenAI API error ${response.status}: ${errorBody}`);
    }

    const result = await response.json();
    const reply =
      result.choices?.[0]?.message?.content?.trim() ??
      "Nu am putut genera un răspuns. Încearcă din nou.";

    return new Response(JSON.stringify({ reply }), {
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  } catch (error) {
    console.error("ai-coach error:", error);
    return new Response(
      JSON.stringify({
        error: "Internal server error",
        reply:
          "Îmi pare rău, am întâmpinat o problemă. Încearcă din nou în câteva secunde.",
      }),
      {
        status: 500,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      },
    );
  }
});
