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
    "Australia"
    "Germany",
    "Japan"
] 

cities = [
    "Pune",
    "Mumbai",
    "Delhi",
    "London",
    "New York",
    "Berlin",
    "Tokyo",
    "Toronto",
    "Sydney"

] 

devices = [
    "Mobile",
    "Desktop",
    "Tablet",
    "Smart TV"
]

subscriptions = [
    "Free",
    "Premium"
]

genders = [
    "Male",
    "Female",
    "Other"
]

rows = [] 

for _ in range(10000):
    rows.append({

        "first_name": fake.first_name(),
        "last_name": fake.last_name(),
        "email": fake.unique.email(),
        "gender": random.choice(genders),

        "date_of_birth": fake.date_of_birth(
            minimum_age=13,
            maximum_age=70
        ),

        "country": random.choice(countries),

        "city": random.choice(cities),

        "subscription_type": random.choice(subscriptions),

        "join_date": fake.date_between(
            start_date="-5y",
            end_date="today"
        ),

        "device_type": random.choice(devices)

    })

df = pd.DataFrame(rows)

BASE_DIR = Path(__file__).resolve().parents[2]
OUTPUT_DIR = BASE_DIR / "data" / "raw" 

OUTPUT_DIR.mkdir(parents=True, exist_ok=True) 

df.to_csv(OUTPUT_DIR /"users.csv", index=False)

print("Users generated successfully!")