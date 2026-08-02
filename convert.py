#!/usr/bin/env python3
"""Convert JPG and JPEG images to WebP."""

from pathlib import Path
import sys

try:
    from PIL import Image, ImageOps
except ImportError:
    print("Pillow is not installed. Install it with: python3 -m pip install Pillow")
    sys.exit(1)


if len(sys.argv) < 2:
    print("Drag one or more JPG or JPEG files onto the launcher.")
    sys.exit(1)

success_count = 0
failed_files = []

for file_path in sys.argv[1:]:
    source_file = Path(file_path)

    if source_file.suffix.lower() not in {".jpg", ".jpeg"}:
        failed_files.append((source_file.name, "Unsupported file type"))
        continue

    output_file = source_file.with_suffix(".webp")

    try:
        with Image.open(source_file) as image:
            image = ImageOps.exif_transpose(image)
            image.convert("RGB").save(output_file, "WEBP", quality=85)
        success_count += 1
    except Exception as error:
        failed_files.append((source_file.name, str(error)))

print("\n" + "=" * 50)
print("CONVERSION COMPLETED")
print("=" * 50)
print(f"Successfully converted: {success_count}")
print(f"Failed or skipped: {len(failed_files)}")

if failed_files:
    print("\nErrors:")
    for filename, error in failed_files:
        print(f"- {filename}: {error}")

print("=" * 50)
