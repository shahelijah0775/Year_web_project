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
            "content": f"""Analyze the essay based on criteria and return a JSON:

topic_compliance: correspondence to the topic, score 0-5, explanation
problem: is the problem formulated, found true/false, analytical_quality low/medium/high, explanation
thesis: is there a thesis, found true/false, quality low/medium/high, explanation
composition: structure and coherence, score 0-5, explanation
conclusion: is there a conclusion and is it related to the thesis, found true/false, related_to_thesis true/false, explanation

Text of the essay:
{essay_text}"""
        }
    ],
    temperature=0.2,
    max_completion_tokens=1024,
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
            "content": f"""Analyze the argumentation in the essay and return a JSON:

score: overall score 0-20
arguments: list of objects with fields argument (text of the argument), has_cause_effect (true/false), supports_thesis (true/false), quality low/medium/high
explanation: general conclusion about the argumentation

Text of the essay:
{essay_text}"""
        }
    ],
    temperature=0.2,
    max_completion_tokens=1024,
    stream=False
)

raw2 = response2.choices[0].message.content
clean2 = raw2.strip().removeprefix("```json").removeprefix("```").removesuffix("```").strip()
result2 = json.loads(clean2)
print(json.dumps(result2, ensure_ascii=False, indent=2))
final_result = {
    "structural_analysis": result,
    "argumentation": result2
}

with open('analysis_result.json', 'w', encoding='utf-8') as f:
    json.dump(final_result, f, ensure_ascii=False, indent=2)