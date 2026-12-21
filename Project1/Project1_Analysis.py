import pandas as pd
import matplotlib.pyplot as plt

data = [
    78, 85, 92, 64, 105, 88, 72, 98, 81,
    110, 69, 75, 83, 90, 94, 101, 86, 79,
    88, 95, 71, 67, 108, 84, 91, 77, 82,
    89, 93, 100, 76, 80, 87, 96, 73, 104,
    68, 82, 88, 92, 85, 74, 97, 81, 89
]

print("Original Data:")
print(data)

n = len(data)
min_val = min(data)
max_val = max(data)
print("\nBasic Statistical Analysis")
print("Number of Observations:", n)
print("Minimum Value:", min_val)
print("Maximum Value:", max_val)

classes = [(64, 71), (72, 79), (80, 87), (88, 95), (96, 103), (104, 111)]
class_labels = [f"{low}-{high}" for low, high in classes]
midpoints = [(low + high) / 2 for low, high in classes]

frequencies = [sum(1 for val in data if low <= val <= high) for low, high in classes]
class_boundaries = [(low - 0.5, high + 0.5) for low, high in classes]
relative_frequencies = [f / n for f in frequencies]

cumulative_frequencies = []
cum_sum = 0
for f in frequencies:
    cum_sum += f
    cumulative_frequencies.append(cum_sum)

cumulative_relative_frequencies = [cf / n for cf in cumulative_frequencies]

frequency_table = pd.DataFrame({
    "Class Limits": class_labels,
    "Class Boundaries": [f"{b[0]}-{b[1]}" for b in class_boundaries],
    "Midpoint": midpoints,
    "Frequency": frequencies,
    "Relative Freq": [round(rf, 4) for rf in relative_frequencies],
    "Cum. Freq": cumulative_frequencies,
    "Cum. Rel. Freq": [round(crf, 4) for crf in cumulative_relative_frequencies]
})

print("\nFrequency Distribution Table:")
print(frequency_table.to_string(index=False))

raw_mean = sum(data) / n
raw_pop_var = sum((x - raw_mean) ** 2 for x in data) / n
raw_samp_var = sum((x - raw_mean) ** 2 for x in data) / (n - 1)
print(f"\nRaw Data Mean: {raw_mean:.4f}")
print(f"Raw Data Population Variance: {raw_pop_var:.4f}")
print(f"Raw Data Sample Variance: {raw_samp_var:.4f}")

grouped_mean = sum(f * x for f, x in zip(frequencies, midpoints)) / n
grouped_pop_var = sum(f * (x - grouped_mean) ** 2 for f, x in zip(frequencies, midpoints)) / n
grouped_samp_var = sum(f * (x - grouped_mean) ** 2 for f, x in zip(frequencies, midpoints)) / (n - 1)
print(f"\nGrouped Data Mean: {grouped_mean:.4f}")
print(f"Grouped Data Population Variance: {grouped_pop_var:.4f}")
print(f"Grouped Data Sample Variance: {grouped_samp_var:.4f}")

plt.figure(figsize=(8, 5))
plt.bar(class_labels, frequencies, width=1.0, edgecolor="black", color="#4C72B0")
plt.title("Histogram for Class Frequencies")
plt.xlabel("Class Limits")
plt.ylabel("Frequency")
plt.grid(axis="y", alpha=0.3)
plt.savefig("p1_histogram_freq.png", dpi=150, bbox_inches="tight")
plt.close()

plt.figure(figsize=(8, 5))
plt.plot(midpoints, frequencies, marker="o", linewidth=2, color="#DD8452")
plt.title("Frequency Polygon")
plt.xlabel("Class Midpoints")
plt.ylabel("Frequency")
plt.grid(True, alpha=0.3)
plt.savefig("p1_polygon_freq.png", dpi=150, bbox_inches="tight")
plt.close()

upper_boundaries = [71.5, 79.5, 87.5, 95.5, 103.5, 111.5]
ogive_x = [63.5] + upper_boundaries
ogive_y = [0] + cumulative_frequencies
plt.figure(figsize=(8, 5))
plt.plot(ogive_x, ogive_y, marker="o", linewidth=2, color="#55A868")
plt.title("Ogive Curve (Cumulative Frequency)")
plt.xlabel("Class Boundaries")
plt.ylabel("Cumulative Frequency")
plt.grid(True, alpha=0.3)
plt.savefig("p1_ogive_freq.png", dpi=150, bbox_inches="tight")
plt.close()

plt.figure(figsize=(8, 5))
plt.bar(class_labels, relative_frequencies, width=1.0, edgecolor="black", color="#8172B3")
plt.title("Histogram for Class Relative Frequencies")
plt.xlabel("Class Limits")
plt.ylabel("Relative Frequency")
plt.grid(axis="y", alpha=0.3)
plt.savefig("p1_histogram_rel.png", dpi=150, bbox_inches="tight")
plt.close()

plt.figure(figsize=(8, 5))
plt.plot(midpoints, relative_frequencies, marker="o", linewidth=2, color="#C44E52")
plt.title("Frequency Polygon for Relative Frequencies")
plt.xlabel("Class Midpoints")
plt.ylabel("Relative Frequency")
plt.grid(True, alpha=0.3)
plt.savefig("p1_polygon_rel.png", dpi=150, bbox_inches="tight")
plt.close()

ogive_y_rel = [0] + cumulative_relative_frequencies
plt.figure(figsize=(8, 5))
plt.plot(ogive_x, ogive_y_rel, marker="o", linewidth=2, color="#937860")
plt.title("Ogive Curve for Cumulative Relative Frequencies")
plt.xlabel("Class Boundaries")
plt.ylabel("Cumulative Relative Frequency")
plt.grid(True, alpha=0.3)
plt.savefig("p1_ogive_rel.png", dpi=150, bbox_inches="tight")
plt.close()
