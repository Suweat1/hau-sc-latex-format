import numpy as np

def calculate_yield(fertilizer, soil_type):
    """计算推荐施肥产量效应"""
    base_yield = 5000  # kg/ha
    if soil_type == "clay":
        factor = 1.15
    elif soil_type == "loam":
        factor = 1.08
    else:
        factor = 1.0

    # NE 推荐施肥增产效应
    increase = base_yield * factor * fertilizer
    return base_yield + increase

# 三种质地土壤的产量计算
for soil in ["sand", "loam", "clay"]:
    result = calculate_yield(0.07, soil)
    print(f"{soil}: {result:.2f} kg/ha")
