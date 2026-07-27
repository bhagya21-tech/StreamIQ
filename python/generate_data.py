import subprocess
import sys

files = [
    "python/generators/generate_categories.py",
    "python/generators/generate_creators.py",
    "python/generators/generate_users.py" 

]

for file in files:
    print(f"Running {file}...")
    subprocess.run([sys.executable, file], check=True)

print("\nAll datasets generated successfully!") 

