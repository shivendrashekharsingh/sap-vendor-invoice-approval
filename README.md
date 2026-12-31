# Vendor Invoice Approval

[Open interactive browser demo](https://shivendrashekharsingh.github.io/sap-vendor-invoice-approval/) · [Source repository](https://github.com/shivendrashekharsingh/sap-vendor-invoice-approval)


An SAP portfolio reference for the following business rule. Invoice and purchase order amounts must match exactly. A mismatch moves the invoice to manual review.

## Scope

The Python business-rule demo and tests run locally. The ABAP files are ADT source templates. SAP activation and BTP deployment have not been verified in a tenant. Review and adapt them to your ABAP release before activation.

## Contents

- ABAP source files contain the table, CDS root view, behavior definition, handler and service templates.
- `domain.py` contains a dependency-free local rule simulation.
- `test_domain.py` covers representative outcomes.
- `PROCESS_AUTOMATION.md` describes the integration or UI design.

## Run locally

Use Python 3.10 or newer from the repository root.

```text
python -m unittest -v test_domain
```

## SAP implementation path

1. Create the table and root CDS view in Eclipse ADT in a suitable development system.
2. Create the behavior definition and behavior pool. Place the local definitions and implementations in the corresponding class includes.
3. Generate the draft table from the behavior definition using the ADT quick fix and align it with the model.
4. Create the service definition and an appropriate service binding. Check the generated metadata in the test system.
5. Follow the design notes and validate the end-to-end flow with synthetic data.

## Interview walkthrough

Invoice and purchase order amounts must match exactly. A mismatch moves the invoice to manual review. Explain the CDS model, the action that changes status, and the local test cases. Then describe the remaining tenant-specific work honestly.

See [PROCESS_AUTOMATION.md](PROCESS_AUTOMATION.md) for the proposed flow.
