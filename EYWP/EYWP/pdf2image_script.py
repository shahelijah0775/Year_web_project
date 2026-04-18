from pdf2image import convert_from_path
import os

pdf_file = r'C:\Users\elijah\OneDrive\Документы\essay.pdf'
output_folder = "App_Data"

if not os.path.exists(output_folder):
    os.makedirs(output_folder)

pages = convert_from_path(pdf_file, dpi=300)

for i, page in enumerate(pages):
    image_name = f'page_{i+1}.jpg'
    path = os.path.join(output_folder, image_name)
    page.save(path, 'JPEG')
    print(f"Saved: {image_name}")

print("Done!")
