import os

from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from dotenv import load_dotenv
from google import genai

load_dotenv()

client = genai.Client(api_key=os.getenv("GEMINI_API_KEY"))

app = FastAPI()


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


@app.post("/ask-ai")
def ask_ai(product: ProductRequest):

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

    Only make claims supported by the product webpage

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

            tools=[{"type": "url_context"}]

        )

        return response.output_text

    except Exception as e:

        print("GEMINI ERROR:", e)

        raise HTTPException(

            status_code=503,

            detail="AI is temporarily unavailable. Please try again in a moment."

        )