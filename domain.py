def evaluate(invoice_cents, po_cents):
    if invoice_cents <= 0 or po_cents <= 0:
        raise ValueError("Amounts must be positive")
    return "approved" if invoice_cents == po_cents else "review"
