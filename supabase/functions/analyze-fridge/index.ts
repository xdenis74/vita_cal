import "jsr:@supabase/functions-js/edge-runtime.d.ts";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const FRIDGE_SCHEMA = {
  type: "object",
  properties: {
    ingredients: {
      type: "array",
      items: { type: "string" },
      description: "List of identified ingredients in Romanian",
    },
    recipes: {
      type: "array",
      items: {
        type: "object",
        properties: {
          name: { type: "string" },
          description: { type: "string", description: "Max 20 words" },
          ingredients: { type: "array", items: { type: "string" } },
          steps: { type: "array", items: { type: "string" } },
          prep_time_minutes: { type: "number" },
          servings: { type: "number" },
          estimated_calories: { type: "number" },
          estimated_protein: { type: "number" },
          estimated_carbs: { type: "number" },
          estimated_fat: { type: "number" },
        },
        required: [
          "name", "description", "ingredients", "steps",
          "prep_time_minutes", "servings", "estimated_calories",
          "estimated_protein", "estimated_carbs", "estimated_fat",
        ],
        additionalProperties: false,
      },
    },
  },
  required: ["ingredients", "recipes"],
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
    const { imageBase64, mimeType } = await req.json();

    if (!imageBase64 || !mimeType) {
      return new Response(
        JSON.stringify({ error: "imageBase64 and mimeType are required" }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    if (imageBase64.length > 13_300_000) {
      return new Response(
        JSON.stringify({ error: "Image too large. Maximum 10MB." }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    const allowedMimeTypes = ["image/jpeg", "image/png", "image/webp", "image/heic"];
    if (!allowedMimeTypes.includes(mimeType)) {
      return new Response(
        JSON.stringify({ error: "Unsupported image format." }),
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
        max_completion_tokens: 4096,
        response_format: {
          type: "json_schema",
          json_schema: {
            name: "fridge_analysis",
            strict: true,
            schema: FRIDGE_SCHEMA,
          },
        },
        messages: [
          {
            role: "system",
            content: `Ești un bucătar expert și nutriționist. Analizează fotografia cu interiorul unui frigider sau cu ingrediente disponibile.

Identifică toate ingredientele vizibile și sugerează 3-5 rețete simple și sănătoase care pot fi preparate cu aceste ingrediente.

IMPORTANT:
- Fii realist cu ingredientele pe care le identifici
- Sugerează rețete simple, sănătoase, care folosesc cât mai multe din ingredientele disponibile
- Estimează valorile nutriționale cât mai realist
- Toate textele trebuie să fie în limba română`,
          },
          {
            role: "user",
            content: [
              {
                type: "image_url",
                image_url: {
                  url: `data:${mimeType};base64,${imageBase64}`,
                  detail: "high",
                },
              },
              {
                type: "text",
                text: "Ce ingrediente vezi și ce rețete pot prepara?",
              },
            ],
          },
        ],
      }),
    });

    if (!response.ok) {
      const errorBody = await response.text();
      console.error("OpenAI API error:", response.status, errorBody);
      return new Response(
        JSON.stringify({ error: "Failed to analyze image", details: errorBody }),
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
    console.error("Error in analyze-fridge function:", error);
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
