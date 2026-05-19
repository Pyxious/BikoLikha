import os

def patch_popular_2():
    file_path = 'products/templates/products/popular.html'
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()

    # Fix the Clear link condition
    old_clear = '''            {% if selected_category %}
                <a href="{% url 'popular' %}" class="popular-clear-link">Clear</a>
            {% endif %}'''
    
    new_clear = '''            {% if selected_categories %}
                <a href="{% url 'popular' %}" class="popular-clear-link">Clear</a>
            {% endif %}'''

    if old_clear in content:
        content = content.replace(old_clear, new_clear)
    else:
        print("Failed to replace old_clear")

    # Fix the pagination links
    # Old pagination part using `selected_category`
    old_pagination = '''    <div class="popular-pagination">
        {% if page_obj.has_previous %}
            <a href="?page={{ page_obj.previous_page_number }}{% if selected_category %}&category={{ selected_category }}{% endif %}" class="popular-page-link" aria-label="Previous page">
                <i class="fas fa-chevron-left"></i>
            </a>
        {% endif %}

        {% for page_num in page_obj.paginator.page_range %}
            {% if page_num == page_obj.number %}
                <span class="popular-page-current">{{ page_num }}</span>
            {% elif page_num >= page_obj.number|add:'-2' and page_num <= page_obj.number|add:'2' %}
                <a href="?page={{ page_num }}{% if selected_category %}&category={{ selected_category }}{% endif %}" class="popular-page-link">{{ page_num }}</a>
            {% elif page_num == 1 or page_num == page_obj.paginator.num_pages %}
                <a href="?page={{ page_num }}{% if selected_category %}&category={{ selected_category }}{% endif %}" class="popular-page-link">{{ page_num }}</a>
            {% elif page_num == page_obj.number|add:'-3' or page_num == page_obj.number|add:'3' %}
                <span class="popular-page-dots">...</span>
            {% endif %}
        {% endfor %}

        {% if page_obj.has_next %}
            <a href="?page={{ page_obj.next_page_number }}{% if selected_category %}&category={{ selected_category }}{% endif %}" class="popular-page-link" aria-label="Next page">
                <i class="fas fa-chevron-right"></i>
            </a>
        {% endif %}
    </div>'''

    new_pagination = '''    <div class="popular-pagination">
        {% if page_obj.has_previous %}
            <a href="?page={{ page_obj.previous_page_number }}{% for cat in selected_categories %}&category={{ cat }}{% endfor %}" class="popular-page-link" aria-label="Previous page">
                <i class="fas fa-chevron-left"></i>
            </a>
        {% endif %}

        {% for page_num in page_obj.paginator.page_range %}
            {% if page_num == page_obj.number %}
                <span class="popular-page-current">{{ page_num }}</span>
            {% elif page_num >= page_obj.number|add:'-2' and page_num <= page_obj.number|add:'2' %}
                <a href="?page={{ page_num }}{% for cat in selected_categories %}&category={{ cat }}{% endfor %}" class="popular-page-link">{{ page_num }}</a>
            {% elif page_num == 1 or page_num == page_obj.paginator.num_pages %}
                <a href="?page={{ page_num }}{% for cat in selected_categories %}&category={{ cat }}{% endfor %}" class="popular-page-link">{{ page_num }}</a>
            {% elif page_num == page_obj.number|add:'-3' or page_num == page_obj.number|add:'3' %}
                <span class="popular-page-dots">...</span>
            {% endif %}
        {% endfor %}

        {% if page_obj.has_next %}
            <a href="?page={{ page_obj.next_page_number }}{% for cat in selected_categories %}&category={{ cat }}{% endfor %}" class="popular-page-link" aria-label="Next page">
                <i class="fas fa-chevron-right"></i>
            </a>
        {% endif %}
    </div>'''

    if old_pagination in content:
        content = content.replace(old_pagination, new_pagination)
    else:
        print("Failed to replace old_pagination")

    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(content)
    print("Patched popular.html successfully")

if __name__ == '__main__':
    patch_popular_2()
