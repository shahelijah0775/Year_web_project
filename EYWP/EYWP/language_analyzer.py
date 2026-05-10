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
            "content": f"""Analyze the style of the essay.
Return a JSON with fields: 
scientific_quality (how scientific the style is), 
conversational_absence (whether conversational expressions are present), 
coherence (coherence of the text), 
score 0-5, 
explanation

Text of the essay:
{essay_text}"""
        }
    ],
    temperature=0.2,
    max_completion_tokens=8192,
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
            "content": f"""Analyze the grammar of the essay.
Return a JSON with fields:
spelling_errors (list of errors),
punctuation_errors (list of errors),
syntax_errors (list of errors),
score 0-5,
summary

Text of the essay:
{essay_text}"""
        }
    ],
    temperature=0.2,
    max_completion_tokens=8192,
    stream=False
)

raw2 = response2.choices[0].message.content
clean2 = raw2.strip().removeprefix("```json").removeprefix("```").removesuffix("```").strip()
result2 = json.loads(clean2)
print(json.dumps(result2, ensure_ascii=False, indent=2))

final_result = {
    "style": result,
    "grammar": result2
}

final_result = {
    "style": result,
    "grammar": result2
}

with open('language_result.json', 'w', encoding='utf-8') as f:
    json.dump(final_result, f, ensure_ascii=False, indent=2)

print("Saved to language_result.json")