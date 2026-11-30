Little Lemon Back-End Developer Capstone — API Endpoints for Insomnia Testing

Static HTML Home Page:
GET http://127.0.0.1:8000/restaurant/

Menu Items API:
GET  /restaurant/menu/
POST /restaurant/menu/
GET  /restaurant/menu/1
PUT  /restaurant/menu/1
DELETE /restaurant/menu/1

Table Booking API (Requires Token Auth Header: Authorization: Token <token>):
GET  /restaurant/booking/tables/
POST /restaurant/booking/tables/
GET  /restaurant/booking/tables/1/
PUT  /restaurant/booking/tables/1/
DELETE /restaurant/booking/tables/1/

User Registration & Token Authentication (Djoser & DRF):
POST /auth/users/
POST /auth/token/login/
POST /auth/token/logout/
POST /restaurant/api-token-auth/

Run Unit Tests:
python manage.py test
