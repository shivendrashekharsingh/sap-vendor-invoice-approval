# Vendor invoice approval workflow

## Proposed flow

1. Capture an invoice reference, purchase order and both amounts in the RAP draft.
2. Activate the draft after required fields are complete. The local rule compares amounts in minor units.
3. Start a SAP Build Process Automation approval task for a matched invoice. Show the reference and amounts to the approver.
4. On an approved decision, invoke the RAP approve action. Matching amounts produce status A. A mismatch produces status M for manual review.
5. Record a rejected decision in the workflow and route it for follow-up. A rejection action is not included in this template.

## Example decision input

```json
{"purchaseOrder":"4500000012","invoiceCents":12500,"poCents":12500}
```

The workflow is a design. The local demo evaluates matching only and does not create a live approval task. Test draft activation and the workflow callback in a suitable SAP tenant.
