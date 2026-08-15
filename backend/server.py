import os

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from dotenv import load_dotenv
from google import genai


# Load the API key from backend/.env
load_dotenv(os.path.join(os.path.dirname(__file__), ".env"))

client = genai.Client(
    api_key=os.getenv("GEMINI_API_KEY")
)

app = FastAPI()


# Allows your Flutter web app in Edge to talk to FastAPI
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=False,
    allow_methods=["*"],
    allow_headers=["*"],
)


# ============================================================
# PRODUCT AI REQUEST
# ============================================================

class ProductRequest(BaseModel):
    name: str
    price: str
    link: str
    answer1: str
    answer2: str
    answer3: str
    answer4: str
    answer5: str
    purchasedProducts: list


# ============================================================
# AI COACH REQUEST
# ============================================================

class CoachRequest(BaseModel):
    budget: str
    goal: str
    spendingStyle: str
    overspendingTrigger: str
    strictness: str
    timeFrame: str


# ============================================================
# PRODUCT ASK AI
# ============================================================

@app.post("/ask-ai")
def ask_ai(product: ProductRequest):

    purchased_products_text = "\n".join(
        [
            f"- {item.get('name', 'Unknown')} - ${item.get('price', 'Unknown')}"
            for item in product.purchasedProducts
        ]
    )

    purchased_products_text = "\n".join(
        f"Name: {p['name']}\nPrice: {p['price']}\nLink: {p['link']}"
        for p in product.purchasedProducts
    )

    prompt = f"""
    Analyze this product using the actual product webpage at the provided link.

    Current product:

    Name: {product.name}

    Price: {product.price}

    Link: {product.link}

    Previously purchased products:
    {purchased_products_text if purchased_products_text else "There are no previously purchased products."}

    Survey:

    1. Do you already own something similar to this product?
    Answer: {product.answer1}

    2. Do you need this product or want it?
    Answer: {product.answer2}

    3. Will you be able to consistently use this product?
    Answer: {product.answer3}

    4. Is this product a good value for the price?
    Answer: {product.answer4}

    5. Is this affordable and within your budget?
    Answer: {product.answer5}

    The previously purchased products are items the user has already bought.

    Compare the current product with the previously purchased products.

    If the current product appears similar to something the user has already purchased,
    mention that clearly and explain why they appear similar.

    If there does not appear to be a similar previously purchased product, say so.

    Only make claims supported by the product webpage.

    Analyze the actual product webpage at the provided link.

    The product webpage is the primary source for information about the product.

    Use the webpage to identify relevant details such as:

    - what the product is
    - its features
    - materials
    - intended use
    - specifications
    - price
    - other useful product information

    The survey answers are provided only as context about the user's situation.

    Do NOT use the survey answers to determine whether the product is a good or bad purchase.

    Do NOT calculate a score.

    Do NOT choose a category.

    Do NOT choose a color.

    Do NOT make the purchase decision.

    The app already has its own logic for determining the product's category and color.

    Instead, explain how the actual product information from the webpage relates to the user's survey answers.

    Only make claims supported by the product webpage or the survey answers.

    Do not invent or assume product information.

    Return only a short, natural-language explanation. Keep explanation to a maximum of three sentences using as little words as possible to get point across.

    Do not include a category, rating, score, or color.
    """

    try:

        response = client.interactions.create(
            model="gemini-3.5-flash",
            input=prompt,
            tools=[
                {
                    "type": "url_context"
                }
            ],
        )

        return response.output_text

    except Exception as e:

        print("GEMINI ERROR:", e)

        raise HTTPException(
            status_code=503,
            detail="AI is temporarily unavailable. Please try again in a moment.",
        )


# ============================================================
# AI SPENDING COACH
# ============================================================

@app.post("/create-plan")
def create_plan(coach: CoachRequest):

    prompt = f"""
You are an AI spending coach.

Create a personalized spending plan based ONLY on the information below.

Budget situation: {coach.budget}
Main financial goal: {coach.goal}
Spending habits: {coach.spendingStyle}
Main overspending trigger: {coach.overspendingTrigger}
Desired plan strictness: {coach.strictness}
Time frame: {coach.timeFrame}

Make the plan practical, personalized, and easy to understand.

Use EXACTLY this format:

YOUR GOAL
Write 1-2 sentences explaining the user's main goal.

YOUR STRATEGY
Write 2-3 sentences describing a realistic strategy based on their answers.

MONTH-BY-MONTH PLAN
Create a month-by-month plan for the user's selected time frame.

For each month, include:

MONTH 1
Goal:
Give one clear goal for the month.

What to do:
1. Give one specific action.
2. Give another specific action.
3. Give another specific action.

Continue this same structure for every month in the user's selected time frame.

If the selected time frame is:
- 1 Month: create Month 1 only
- 3 Months: create Month 1 through Month 3
- 6 Months: create Month 1 through Month 6
- 1 Year: create Month 1 through Month 12

Make each month build on the previous month.
Do not repeat the exact same goals every month.

WATCH OUT FOR
Give specific advice for dealing with the user's stated overspending trigger.

SUCCESS TARGET
Explain what realistic progress could look like by the end of the selected time frame.

Important formatting rules:
Do not use Markdown.
Do not use hashtags or # symbols.
Do not use asterisks.
Do not use bold formatting.
Do not use bullet symbols.
Only use the section titles and numbered steps shown above.
Keep each month concise.
Do not invent the user's income, debt, expenses, or other financial information.
Do not provide investment, tax, or legal advice.
"""

    try:

        response = client.interactions.create(
            model="gemini-3.5-flash",
            input=prompt,
        )

        return response.output_text

    except Exception as e:

        print("GEMINI COACH ERROR:", e)

        raise HTTPException(
            status_code=503,
            detail="AI is temporarily unavailable. Please try again in a moment.",
        )