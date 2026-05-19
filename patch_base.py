import os

file_path = 'products/templates/products/base.html'
with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

old_nav = '''        <!-- ARTISTS LINK -->
        <a href="{% url 'artists' %}" 
           class="nav-link-custom {% if request.resolver_match.url_name == 'artists' %}active-page{% endif %}">
           ARTISTS
        </a>

        <!-- POPULAR LINK -->'''

new_nav = '''        <!-- ARTISTS LINK -->
        <a href="{% url 'artists' %}" 
           class="nav-link-custom {% if request.resolver_match.url_name == 'artists' %}active-page{% endif %}">
           ARTISTS
        </a>

        <!-- CATEGORIES LINK -->
        <a href="{% url 'categories_overview' %}" 
           class="nav-link-custom {% if request.resolver_match.url_name == 'categories_overview' %}active-page{% endif %}">
           CATEGORIES
        </a>

        <!-- POPULAR LINK -->'''

if old_nav in content:
    content = content.replace(old_nav, new_nav)
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(content)
    print('Done!')
else:
    print('Failed to find target block in base.html')
