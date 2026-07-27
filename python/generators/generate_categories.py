import pandas as pd 
import sys 
from pathlib import Path
print(sys.executable) 

categories = [
    "Gaming",
    "Education",
    "Music",
    "Technology",
    "Finance",
    "Travel",
    "Food",
    "Sports",
    "Comedy",
    "Lifestyle",
    "Movies",
    "News",
    "Health",
    "Fashion",
    "Science",
    "Animation",
    "Photography",
    "Business",
    "DIY",
    "Pets"
]

df = pd.DataFrame({
    "category_frame": categories
})

BASE_DIR = Path(__file__).resolve().parents[2]
OUTPUT_DIR = BASE_DIR / "data" / "raw" 

OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

df.to_csv(OUTPUT_DIR / "categories.csv", index=False) 

print("Categories generated successfully!")