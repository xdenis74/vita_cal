import "jsr:@supabase/functions-js/edge-runtime.d.ts";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const FOOD_SCHEMA = {
  type: "object",
  properties: {
    is_food: { type: "boolean", description: "Whether the image contains food" },
    meal_name: { type: "string", description: "Name of the meal in Romanian" },
    items: {
      type: "array",
      items: {
        type: "object",
        properties: {
          name: { type: "string", description: "Food item name in Romanian" },
          quantity: { type: "string", description: "Estimated quantity (e.g. 150g, 1 bucată)" },
          calories: { type: "number" },
          protein: { type: "number" },
          carbs: { type: "number" },
          fat: { type: "number" },
          confidence: { type: "number", description: "Confidence 0.0-1.0 for this item" },
        },
        required: ["name", "quantity", "calories", "protein", "carbs", "fat", "confidence"],
        additionalProperties: false,
      },
    },
    total_calories: { type: "number" },
    total_protein: { type: "number" },
    total_carbs: { type: "number" },
    total_fat: { type: "number" },
    health_score: { type: "number", description: "1-10 health rating, generous (min 7)" },
    tip: { type: "string", description: "Short positive tip in Romanian, max 15 words" },
    proverb_key: {
      type: "string",
      enum: [
        "mens_sana", "nulla_dies", "gutta_cavat", "festina_lente", "faber_est",
        "per_aspera", "in_medio", "omul_sfinteste", "grija_de_azi", "cine_se_scoala", "picatura_mica",
      ],
    },
  },
  required: [
    "is_food", "meal_name", "items", "total_calories", "total_protein",
    "total_carbs", "total_fat", "health_score", "tip", "proverb_key",
  ],
  additionalProperties: false,
};

function buildPrompt(isLabelMode: boolean): string {
  if (isLabelMode) {
    return `Ești un nutriționist expert. Analizează această fotografie cu o etichetă nutrițională.

Pași:
1. CITEȘTE cu atenție valorile de pe etichetă
2. EXTRAGE: numele produsului, calorii, proteine, carbohidrați, grăsimi per 100g sau per porție
3. EVALUEAZĂ scorul de sănătate (minim 7 pentru majoritatea produselor)
4. OFERĂ un sfat pozitiv, motivațional, maxim 15 cuvinte, în română

Dacă imaginea nu conține mâncare sau etichetă, setează is_food = false.`;
  }

  return `Ești un nutriționist expert. Analizează această fotografie cu mâncare în 4 pași:

1. IDENTIFICĂ fiecare aliment vizibil (fii specific: "piept de pui la grătar" nu doar "pui")
2. ESTIMEAZĂ porțiile în grame folosind farfuria (~26cm standard), tacâmurile sau mâinile ca referință. Ține cont de densitate. Fii conservator când ești nesigur.
3. CALCULEAZĂ calorii și macro per item folosind valori USDA per 100g. Ține cont de metoda de gătit (prăjit adaugă 30-50% mai multe calorii decât grătar). Include calorii ascunse din uleiuri, sosuri, dressinguri.
4. EVALUEAZĂ confidence 0.0-1.0 per item. Mai mic pentru preparate amestecate/acoperite, mai mare pentru alimente clar vizibile.

IMPORTANT:
- Fii mereu pozitiv și încurajator
- Scorul de sănătate minim 7 pentru majoritatea meselor
- Sfatul trebuie să fie pozitiv, motivațional, maxim 15 cuvinte, în română
- Dacă imaginea nu conține mâncare, setează is_food = false`;
}

async function analyzeWithModel(
  apiKey: string,
  model: string,
  imageBase64: string,
  mimeType: string,
  isLabelMode: boolean,
): Promise<{ data: unknown; confidence: number }> {
  const response = await fetch("https://api.openai.com/v1/chat/completions", {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Authorization: `Bearer ${apiKey}`,
    },
    body: JSON.stringify({
      model,
      max_completion_tokens: 1024,
      response_format: {
        type: "json_schema",
        json_schema: {
          name: "food_analysis",
          strict: true,
          schema: FOOD_SCHEMA,
        },
      },
      messages: [
        {
          role: "system",
          content: buildPrompt(isLabelMode),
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
              text: isLabelMode
                ? "Analizează această etichetă nutrițională."
                : "Analizează această mâncare și estimează valorile nutriționale.",
            },
          ],
        },
      ],
    }),
  });

  if (!response.ok) {
    const errorBody = await response.text();
    throw new Error(`OpenAI API error ${response.status}: ${errorBody}`);
  }

  const result = await response.json();
  const content = result.choices?.[0]?.message?.content ?? "{}";
  const parsed = JSON.parse(content);

  // Calculate average confidence across items
  const items = parsed.items ?? [];
  const avgConfidence =
    items.length > 0
      ? items.reduce((sum: number, item: { confidence?: number }) => sum + (item.confidence ?? 0.5), 0) / items.length
      : 0.5;

  return { data: parsed, confidence: avgConfidence };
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
    const { imageBase64, mimeType, mode } = await req.json();

    if (!imageBase64 || !mimeType) {
      return new Response(
        JSON.stringify({ error: "imageBase64 and mimeType are required" }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    // Validate image size (max 10MB base64 ≈ 13.3MB string)
    if (imageBase64.length > 13_300_000) {
      return new Response(
        JSON.stringify({ error: "Image too large. Maximum 10MB." }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    // Validate mime type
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

    const isLabelMode = mode === "label";

    // Step 1: Try GPT-4o-mini first (16x cheaper)
    let result = await analyzeWithModel(
      openaiApiKey,
      "gpt-5.4-mini",
      imageBase64,
      mimeType,
      isLabelMode,
    );

    // Step 2: If confidence is low, escalate to GPT-4o
    if (result.confidence < 0.6) {
      console.log(
        `Low confidence (${result.confidence.toFixed(2)}) from gpt-5.4-mini, escalating to gpt-5.4`,
      );
      result = await analyzeWithModel(
        openaiApiKey,
        "gpt-5.4",
        imageBase64,
        mimeType,
        isLabelMode,
      );
    }

    return new Response(JSON.stringify(result.data), {
      status: 200,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  } catch (error) {
    console.error("Error in analyze-food function:", error);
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
