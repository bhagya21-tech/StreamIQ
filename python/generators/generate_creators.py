from faker import Faker 
import pandas as pd 
import random
from pathlib import Path

fake = Faker()

countries = [
    "India",
    "USA",
    "UK",
    "Canada",
    "Australia",
    "Germany",
    "Japan",
    "Brazil",
    "France",
    "Singapore"
]

data = []

for _ in range(5000):

    data.append({
        "creator_name": fake.name(),
        "email": fake.unique.email(),
        "country": random.choice(countries),

        "join_date": fake.date_between(
            start_date="-6y",
            end_date="today"
        )
    })

df = pd.DataFrame(data)

BASE_DIR = Path(__file__).resolve().parents[2]
OUTPUT_DIR = BASE_DIR / "data" / "raw" 

OUTPUT_DIR.mkdir(parents=True, exist_ok=True) 

df.to_csv(OUTPUT_DIR /"creators.csv", index=False) 

print("Creators generated.")