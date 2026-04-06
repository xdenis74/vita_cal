import "jsr:@supabase/functions-js/edge-runtime.d.ts";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const ESTIMATE_SCHEMA = {
  type: "object",
  properties: {
    meal_name: { type: "string", description: "Name in Romanian" },
    items: {
      type: "array",
      items: {
        type: "object",
        properties: {
          name: { type: "string" },
          quantity: { type: "string" },
          calories: { type: "number" },
          protein: { type: "number" },
          carbs: { type: "number" },
          fat: { type: "number" },
        },
        required: ["name", "quantity", "calories", "protein", "carbs", "fat"],
        additionalProperties: false,
      },
    },
    total_calories: { type: "number" },
    total_protein: { type: "number" },
    total_carbs: { type: "number" },
    total_fat: { type: "number" },
    health_score: { type: "number" },
    tip: { type: "string" },
    proverb_key: {
      type: "string",
      enum: [
        "mens_sana", "nulla_dies", "gutta_cavat", "festina_lente", "faber_est",
        "per_aspera", "in_medio", "omul_sfinteste", "grija_de_azi", "cine_se_scoala", "picatura_mica",
      ],
    },
  },
  required: [
    "meal_name", "items", "total_calories", "total_protein",
    "total_carbs", "total_fat", "health_score", "tip", "proverb_key",
  ],
  additionalProperties: false,
};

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
    const { description } = await req.json();

    if (!description) {
      return new Response(
        JSON.stringify({ error: "description is required" }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    if (description.length > 500) {
      return new Response(
        JSON.stringify({ error: "Description too long." }),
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

    const response = await fetch("https://api.openai.com/v1/chat/completions", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        Authorization: `Bearer ${openaiApiKey}`,
      },
      body: JSON.stringify({
        model: "gpt-5.4-mini",
        max_completion_tokens: 1024,
        response_format: {
          type: "json_schema",
          json_schema: {
            name: "food_estimate",
            strict: true,
            schema: ESTIMATE_SCHEMA,
          },
        },
        messages: [
          {
            role: "system",
            content: `Ești un nutriționist expert. Estimează valorile nutriționale pentru alimentul/masa descris de utilizator.

IMPORTANT:
- Estimează cât mai realist posibil pe baza porției standard sau a descrierii date
- Dacă utilizatorul specifică o cantitate (ex: "200g", "mare", "mic"), ajustează proporțional
- Dacă nu specifică cantitate, estimează pentru o porție standard
- Dacă mâncarea are mai multe componente (ex: "shaorma mare" = carne, lipie, legume, sos), listează-le separat în items
- Fii pozitiv și încurajator
- Sfatul trebuie să fie pozitiv, motivațional, maxim 15 cuvinte, în limba română
- Scorul de sănătate minim 7 pentru majoritatea meselor`,
          },
          {
            role: "user",
            content: `Estimează valorile nutriționale pentru: "${description}"`,
          },
        ],
      }),
    });

    if (!response.ok) {
      const errorBody = await response.text();
      console.error("OpenAI API error:", response.status, errorBody);
      return new Response(
        JSON.stringify({ error: "Failed to estimate food", details: errorBody }),
        {
          status: response.status,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    const data = await response.json();
    const content = data.choices?.[0]?.message?.content ?? "{}";
    const parsed = JSON.parse(content);

    return new Response(JSON.stringify(parsed), {
      status: 200,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  } catch (error) {
    console.error("Error in estimate-food function:", error);
    return new Response(
      JSON.stringify({
        error: "Internal server error",
        message: error instanceof Error ? error.message : "Unknown error",
      }),
      {
        status: 500,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      },
    );
  }
});
