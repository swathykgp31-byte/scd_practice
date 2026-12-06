-- scd type1
import pandas as pd
products = {
    "productID": [101,102,103,104,105,106,107,108,109,110],
    "productName": ["Wireless Mouse","Office Chair","Notebook Set","LED Monitor","Standing Desk",
        "Backpack","Water Bottle","Desk Lamp","Bluetooth Speaker","Notebook Cover"],
    "category": ["Electronics","Furniture","Stationery","Electronics","Furniture","Accessories",
                 "Accessories","Furniture","Electronics","Stationery"],
    "price": [ 799, 4500, 150, 9500, 12000,1200, 350, 899, 2500, 99],
    "supplier": ["TechSource","ComfortWorks","PaperPlus","TechSource","ComfortWorks","UrbanGear",
                 "UrbanGear","ComfortWorks","TechSource","PaperPlus"]
    }
scd1_df = pd.DataFrame(products)
scd2_df = pd.DataFrame(products)
scd3_df = pd.DataFrame(products)
print("SCD Type 1")
print(scd1_df)
def scd1_update(df, product_id, updates_dict):
  for column, new_value in updates_dict.items():
    df.loc[df["productID"] == product_id, column] = new_value
    
  return df

-- scd type 2
import pandas as pd
import datetime

scd2_df = pd.DataFrame(products)
scd2_df["StartDate"] = "2024-01-01"
scd2_df["EndDate"] = None
scd2_df["IsCurrent"] = 1

def scd2_update(df, product_id, updates_dict):

    today = datetime.date.today().isoformat()

    mask = (
        (df["productID"] == product_id) &
        (df["IsCurrent"] == 1)
    )

    if not mask.any():
        print("Product not found")
        return df
    df.loc[mask, "EndDate"] = today
    df.loc[mask, "IsCurrent"] = 0

    new_row = df.loc[mask].iloc[0].copy()
    for column, new_value in updates_dict.items():
        new_row[column] = new_value

    new_row["StartDate"] = today
    new_row["EndDate"] = None
    new_row["IsCurrent"] = 1

    df = pd.concat(
        [df, pd.DataFrame([new_row])],
        ignore_index=True
    )

    return df

scd2_df = scd2_update(scd2_df, 101, {"price": 699})
scd2_df = scd2_update(scd2_df, 104, {"supplier": "VisionTech"})
scd2_df = scd2_update(scd2_df, 106, {"category": "Travel"})
scd2_df = scd2_update(scd2_df, 108, {"price": 749})

active_rows = scd2_df[scd2_df["IsCurrent"] == 1]

print(active_rows)

scd1_update(scd1_df, 101, {"price": 699})
scd1_update(scd1_df, 108, {"price": 749})
scd1_update(scd1_df, 104, {"supplier": "visionTech"})
scd1_update(scd1_df, 106, {"category": "Travel"})

print(scd1_df)

-- scd type 3
import pandas as pd
scd3_df = pd.DataFrame(products)
scd3_df["previous_price"] = None
scd3_df["previous_supplier"] = None
scd3_df["previous_category"] = None


def scd3_update(df, product_id, updates_dict):

    mask = df["productID"] == product_id

    if not mask.any():
        print("Product not found")
        return df

    for column, new_value in updates_dict.items():

        previous_column = "previous_" + column

        df.loc[mask, previous_column] = df.loc[mask, column]

        df.loc[mask, column] = new_value

    return df

scd3_df = scd3_update(scd3_df, 101, {"price": 699})
scd3_df = scd3_update(scd3_df, 104, {"supplier": "visionTech"})
scd3_df = scd3_update(scd3_df, 106, {"category": "travel"})
scd3_df = scd3_update(scd3_df, 108, {"price": 749})

print(scd3_df)

type 1
   productID        productName     category  price      supplier
0        101     Wireless Mouse  Electronics    699    TechSource
1        102       Office Chair    Furniture   4500  ComfortWorks
2        103       Notebook Set   Stationery    150     PaperPlus
3        104        LED Monitor  Electronics   9500    visionTech
4        105      Standing Desk    Furniture  12000  ComfortWorks
5        106           Backpack       Travel   1200     UrbanGear
6        107       Water Bottle  Accessories    350     UrbanGear
7        108          Desk Lamp    Furniture    749  ComfortWorks
8        109  Bluetooth Speaker  Electronics   2500    TechSource
9        110     Notebook Cover   Stationery     99     PaperPlus

type 2
    productID        productName     category  price      supplier  \
1         102       Office Chair    Furniture   4500  ComfortWorks   
2         103       Notebook Set   Stationery    150     PaperPlus   
4         105      Standing Desk    Furniture  12000  ComfortWorks   
6         107       Water Bottle  Accessories    350     UrbanGear   
8         109  Bluetooth Speaker  Electronics   2500    TechSource   
9         110     Notebook Cover   Stationery     99     PaperPlus   
10        101     Wireless Mouse  Electronics    699    TechSource   
11        104        LED Monitor  Electronics   9500    VisionTech   
12        106           Backpack       Travel   1200     UrbanGear   
13        108          Desk Lamp    Furniture    749  ComfortWorks   

     StartDate EndDate  IsCurrent  
1   2024-01-01    None          1  
2   2024-01-01    None          1  
4   2024-01-01    None          1  
6   2024-01-01    None          1  
8   2024-01-01    None          1  
9   2024-01-01    None          1  
10  2026-12-06    None          1  
11  2026-12-06    None          1  
12  2026-12-06    None          1  
13  2026-12-06    None          1  

type 3
   productID        productName     category  price      supplier  \
0        101     Wireless Mouse  Electronics    699    TechSource   
1        102       Office Chair    Furniture   4500  ComfortWorks   
2        103       Notebook Set   Stationery    150     PaperPlus   
3        104        LED Monitor  Electronics   9500    visionTech   
4        105      Standing Desk    Furniture  12000  ComfortWorks   
5        106           Backpack       travel   1200     UrbanGear   
6        107       Water Bottle  Accessories    350     UrbanGear   
7        108          Desk Lamp    Furniture    749  ComfortWorks   
8        109  Bluetooth Speaker  Electronics   2500    TechSource   
9        110     Notebook Cover   Stationery     99     PaperPlus   

  previous_price previous_supplier previous_category  
0            799              None              None  
1           None              None              None  
2           None              None              None  
3           None        TechSource              None  
4           None              None              None  
5           None              None       Accessories  
6           None              None              None  
7            899              None              None  
8           None              None              None  
9           None              None              None  
