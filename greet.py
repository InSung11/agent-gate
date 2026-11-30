import sys

name = sys.argv[1].strip() if len(sys.argv) > 1 else ""
name = name or "world"
print(f"Hello, {name}!")
