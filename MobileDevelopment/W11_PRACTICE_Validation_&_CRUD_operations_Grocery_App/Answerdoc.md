**1 What information does a Grocery hold? What does a GroceryCategory hold?**

hold name, quanity, category(enum that store label and color), id

**2 Who creates the GroceryService? How does the GroceryScreen get access to it?**

main cause to seperate ui from logic ensure it start when the app start
**3 Why does GroceryService.groceries return List.unmodifiable(...)?**

GroceryService.groceries return list.unmodifiable because to protect the service internal list from being accidently change
**Which methods does GroceryService offer? Which ones are not used yet?**

add and remove are not used yet is remove
