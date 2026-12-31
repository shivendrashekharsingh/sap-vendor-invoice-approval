@EndUserText.label: 'Vendor Invoice Approval'
define root view entity ZI_VendorInvoice
  as select from zvinv_hdr
{
  key id as InvoiceId,
      purchase_order as PurchaseOrder,
      invoice_cents as InvoiceCents,
      po_cents as PoCents,
      status as Status,
      @Semantics.systemDateTime.lastChangedAt: true
      changed_at as ChangedAt
}
