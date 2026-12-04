# Simple Web Store

## Description and Features
This is a simple web store where users can buy and review different products. Users can view items and their reviews, add them to their cart, and finally checkout their cart. They can also view their previous orders as well as read and write reviews for each product. Along side the capabilities of regular users, admin users can also add additional products to the store as well as view all orders in the system.

## Models and Associations
Each individual product is it's own model and has many reviews which in itself is another model. A user is it's own model and has exactly 1 cart model under their id. The cart model stores cartprods which reference both the cart they belong to and the product they are containing. When an order is made, an order model is created with associated cartprods for the order.

## Running the program
First seed the program with
```rails db:seed```
then run with
```rails server```
You can either create your own user/admin or use one of the sample user/admin:

| Username | Password | Notes |
| :--- | :---: | ---: |
| Left-aligned | Center-aligned | Right-aligned |
| User1 | Password | Already has an order created |
| User2 | Password |  |
| Admin | Password | Has admin privledges |

## Limitations
A known limitation is the lack of favorites and advanced filtering features. While users can store products they want in their cart, they cannot both checkout their cart while having a separate list of products they are considering. Additionally, the website only supports searching by name and not by description, category, etc.


