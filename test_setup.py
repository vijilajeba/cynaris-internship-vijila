import pandas as pd
import numpy as np

data = {
    "Name": ["Arun", "Priya", "Kumar"],
    "Marks": [85, 90, 78]
}

df = pd.DataFrame(data)

print(df)
print("Average marks:", np.mean(df["Marks"]))