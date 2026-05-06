import os
import json
from groq import Groq

with open('recognized_text.txt', 'r', encoding='utf-8') as f:
    essay_text = f.read()

client = Groq(api_key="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")

print(essay_text[:200])

response = client.chat.completions.create(
    model="llama-3.3-70b-versatile",
    messages=[
        {
            "role": "system",
            "content": "You are an expert in evaluating historical essays for Russian History olympiad. Answer strictly in JSON, without explanations outside the JSON. Response language: English."
        },
        {
            "role": "user",
            "content": f"""Extract all dates, events, and personalities from the essay. Check the correctness and relevance of each. Return a JSON with fields: facts (list of objects with type, value, correct, explanation), score 0-10, summary.

Text of the essay:
{essay_text}"""
        }
    ],
    temperature=0.1,
    max_completion_tokens=2048,
    stream=False
)

raw = response.choices[0].message.content
clean = raw.strip().removeprefix("```json").removeprefix("```").removesuffix("```").strip()
result = json.loads(clean)
print(json.dumps(result, ensure_ascii=False, indent=2))

response2 = client.chat.completions.create(
    model="llama-3.3-70b-versatile",
    messages=[
        {
            "role": "system",
            "content": "You are an expert in evaluating historical essays for Russian History olympiad. Answer strictly in JSON, without explanations outside the JSON. Response language: English."
        },
        {
            "role": "user",
            "content": f"""Extract all historical terms from the essay. Check the correctness of their usage and relevance. Return a JSON with fields: terms (list of objects with term, used_correctly, explanation), score 0-5, summary.

Text of the essay:
{essay_text}"""
        }
    ],
    temperature=0.1,
    max_completion_tokens=2048,
    stream=False
)

raw2 = response2.choices[0].message.content
clean2 = raw2.strip().removeprefix("```json").removeprefix("```").removesuffix("```").strip()
result2 = json.loads(clean2)
print(json.dumps(result2, ensure_ascii=False, indent=2))

final_result = {
    "fact_checking": result,
    "term_checking": result2
}

with open('fact_check_result.json', 'w', encoding='utf-8') as f:
    json.dump(final_result, f, ensure_ascii=False, indent=2)

print("Saved to fact_check_result.json")