from collections import Counter

# ==================
# ===== PART 1 =====
# ==================

# Input
with open("inputs/day_01.txt", "r") as f:
    input = [line.strip() for line in f]

count = Counter(input)

top_3 = count.most_common(3)

product = 1
for i in top_3:
    product *= int(i[0])

# Answer
print(f"The answer to part 1 is: {product}")

# ==================
# ===== PART 2 =====
# ==================

bottom_3 = count.most_common()[-3:]

bottom_product = 1
for i in bottom_3:
    bottom_product *= int(i[0])

# Answer
print(f"The answer to part 2 is: {bottom_product}")