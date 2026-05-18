from django.contrib import admin
from django.urls import path, include # Add 'include'

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', include('products.urls')), # Connect your app
]

handler404 = 'products.views.custom_page_not_found'