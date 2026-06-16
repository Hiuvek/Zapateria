function formatMoney(value) {
    return new Intl.NumberFormat('es-MX', {
        style: 'currency',
        currency: 'MXN'
    }).format(Number(value || 0));
}

function recalcRows(selector, totalSelector) {
    let total = 0;
    document.querySelectorAll(selector).forEach((row) => {
        const qty = Number(row.querySelector('[data-qty]')?.value || 0);
        const priceInput = row.querySelector('[data-price]');
        const select = row.querySelector('[data-item-select]');

        if (select && priceInput && priceInput.dataset.autofill === '1') {
            const selected = select.options[select.selectedIndex];
            if (selected?.dataset.price) {
                priceInput.value = selected.dataset.price;
            }
        }

        const price = Number(priceInput?.value || 0);
        const subtotal = qty * price;
        const subtotalNode = row.querySelector('[data-subtotal]');
        if (subtotalNode) {
            subtotalNode.textContent = formatMoney(subtotal);
        }
        total += subtotal;
    });

    const totalNode = document.querySelector(totalSelector);
    if (totalNode) {
        totalNode.textContent = formatMoney(total);
    }
}

function cloneTemplate(templateId, targetId) {
    const template = document.getElementById(templateId);
    const target = document.getElementById(targetId);
    if (!template || !target) {
        return;
    }
    target.appendChild(template.content.cloneNode(true));
}

document.addEventListener('click', (event) => {
    const addSale = event.target.closest('[data-add-sale-row]');
    if (addSale) {
        cloneTemplate('sale-row-template', 'sale-rows');
        recalcRows('.sale-row', '[data-sale-total]');
    }

    const addPurchase = event.target.closest('[data-add-purchase-row]');
    if (addPurchase) {
        cloneTemplate('purchase-row-template', 'purchase-rows');
        recalcRows('.purchase-row', '[data-purchase-total]');
    }

    const remove = event.target.closest('[data-remove-row]');
    if (remove) {
        remove.closest('[data-row]')?.remove();
        recalcRows('.sale-row', '[data-sale-total]');
        recalcRows('.purchase-row', '[data-purchase-total]');
    }

    const confirmable = event.target.closest('[data-confirm]');
    if (confirmable && !confirm(confirmable.dataset.confirm)) {
        event.preventDefault();
    }
});

document.addEventListener('input', () => {
    recalcRows('.sale-row', '[data-sale-total]');
    recalcRows('.purchase-row', '[data-purchase-total]');
});

document.addEventListener('change', () => {
    recalcRows('.sale-row', '[data-sale-total]');
    recalcRows('.purchase-row', '[data-purchase-total]');
});

document.addEventListener('DOMContentLoaded', () => {
    recalcRows('.sale-row', '[data-sale-total]');
    recalcRows('.purchase-row', '[data-purchase-total]');
});
