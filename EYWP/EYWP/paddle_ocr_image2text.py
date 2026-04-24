import os
os.environ['FLAGS_use_mkldnn'] = '0'
os.environ['PADDLE_PDX_DISABLE_MODEL_SOURCE_CHECK'] = 'True'
from paddleocr import PaddleOCR

ocr = PaddleOCR(use_angle_cls=True, lang='ru')

image_folder = 'C:\\Users\\elijah\\source\\repos\\Year_web_project1\\EYWP\\EYWP\\App_Data'
output_text_file = 'recognized_text.txt'

with open(output_text_file, 'w', encoding='utf-8') as f:
    for image_name in sorted(os.listdir(image_folder)):
        if image_name.lower().endswith(('.jpg', '.jpeg', '.png')):
            img_path = os.path.join(image_folder, image_name)
            print(f"Processing {img_path}...")
            result = ocr.ocr(img_path)
            
            if result:
                for res in result:
                    if res: 
                        for line in res:
                            text = line[1][0]
                            f.write(text + '\n')
                f.write('\n')

print(f"Recognition completed. Results saved to {output_text_file}.")
result = ocr.ocr(img_path)
words = []
if result:
    for res in result:
        if res:
            for line in res:
                text = line[1][0].strip()
                if len(text) >= 3:
                    words.append(text)

text = ' '.join(words)
print(type(result))
print(result)