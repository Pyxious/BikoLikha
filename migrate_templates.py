import re

# 1. Add Delete Category Modal to product_modals.html
with open('products/templates/admin/includes/product_modals.html', 'r', encoding='utf-8') as f:
    modals = f.read()

delete_modal = '''
<!-- 1.5 DELETE CATEGORY MODAL -->
<div class="modal fade" id="deleteCategoryModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg" style="border-radius: 20px;">
            <form method="POST">
                {% csrf_token %}
                <div class="modal-header border-0 pb-0">
                    <h5 class="fw-bold">Delete Category</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4 text-start">
                    <div class="mb-3">
                        <label class="form-label small fw-bold text-muted">Select Category to Delete</label>
                        <select name="category_id" class="form-select" required>
                            <option value="" disabled selected>Select a category...</option>
                            {% for cat in categories %}
                            <option value="{{ cat.category_id }}">{{ cat.category_name }}</option>
                            {% endfor %}
                        </select>
                    </div>
                    <p class="text-danger small mb-0"><i class="fas fa-exclamation-triangle me-1"></i> Warning: Deleting a category may affect products associated with it. Please reassign products before deleting.</p>
                </div>
                <div class="modal-footer border-0 p-4 pt-0">
                    <button type="button" class="btn btn-light rounded-pill px-4 border" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" name="delete_category" class="btn btn-danger rounded-pill px-5 fw-bold">Delete Category</button>
                </div>
            </form>
        </div>
    </div>
</div>
'''

if 'id="deleteCategoryModal"' not in modals:
    modals = modals.replace('<!-- 2. ADD PRODUCT MODAL -->', delete_modal + '\n<!-- 2. ADD PRODUCT MODAL -->')
    with open('products/templates/admin/includes/product_modals.html', 'w', encoding='utf-8') as f:
        f.write(modals)

# 2. Add Delete Category button to admin_products.html
with open('products/templates/admin/admin_products.html', 'r', encoding='utf-8') as f:
    products = f.read()

target_btn = '<button class="btn btn-outline-dark rounded-pill px-4 fw-bold shadow-sm" data-bs-toggle="modal" data-bs-target="#categoryModal">+ Category</button>'
replacement_btn = target_btn + '\n        <button class="btn btn-outline-danger rounded-pill px-4 fw-bold shadow-sm" data-bs-toggle="modal" data-bs-target="#deleteCategoryModal">- Category</button>'

if 'data-bs-target="#deleteCategoryModal"' not in products:
    products = products.replace(target_btn, replacement_btn)
    with open('products/templates/admin/admin_products.html', 'w', encoding='utf-8') as f:
        f.write(products)

# 3. Move Artist Applications from admin_users.html to manage_artists.html
with open('products/templates/admin/admin_users.html', 'r', encoding='utf-8') as f:
    users_html = f.read()

# Extract styles
style_start = users_html.find('/* --- Application List Styles --- */')
style_end = users_html.find('</style>', style_start)
app_styles = users_html[style_start:style_end].strip()
users_html = users_html.replace('    /* --- Application List Styles --- */', '/* DELETED */').replace(app_styles, '')

# Extract Received Shell
shell_start = users_html.find('<div class="received-shell" id="artist-applications">')
shell_end = users_html.find('<!-- SCRIPTS (LINTER FRIENDLY) -->')
app_shell = users_html[shell_start:shell_end].strip()
users_html = users_html.replace(users_html[shell_start:shell_end], '\n')

# Extract Modals
modals_start = users_html.find('<!-- MODALS -->')
modals_end = users_html.find('{% endblock %}')
app_modals = users_html[modals_start:modals_end].strip()
users_html = users_html.replace(users_html[modals_start:modals_end], '\n')

with open('products/templates/admin/admin_users.html', 'w', encoding='utf-8') as f:
    f.write(users_html)

with open('products/templates/admin/manage_artists.html', 'r', encoding='utf-8') as f:
    artists_html = f.read()

if 'id="artist-applications"' not in artists_html:
    # insert styles
    style_idx = artists_html.find('</style>')
    if style_idx != -1:
        artists_html = artists_html[:style_idx] + '\n    ' + app_styles + '\n' + artists_html[style_idx:]
    
    # insert shell before script
    script_idx = artists_html.find('<script>')
    if script_idx != -1:
        artists_html = artists_html[:script_idx] + app_shell + '\n\n' + artists_html[script_idx:]
    
    # insert modals before endblock
    endblock_idx = artists_html.find('{% endblock %}')
    if endblock_idx != -1:
        artists_html = artists_html[:endblock_idx] + app_modals + '\n' + artists_html[endblock_idx:]
    
    with open('products/templates/admin/manage_artists.html', 'w', encoding='utf-8') as f:
        f.write(artists_html)

print('Success')
