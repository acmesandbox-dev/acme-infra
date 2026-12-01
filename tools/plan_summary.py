"""Summarise a terraform plan JSON file (sandbox helper)."""
import json
import sys

plan = json.load(open(sys.argv[1]))
for rc in plan.get("resource_changes", []):
    print(rc["change"]["actions"], rc["address"])
