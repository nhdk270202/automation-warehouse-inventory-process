# Automation Warehouse Inventory Process

## Problem

Warehouse inventory control is difficult when stock movements are tracked manually across periods. The main operational risks are unclear beginning balance, delayed stock visibility, and weak traceability between inbound, outbound, and ending stock.

This workbook solves a practical warehouse problem: each period needs to start from the previous period's ending stock, record new transactions during the current period, and produce a clear closing inventory report.

## Process

The workbook follows a simple inventory rollforward process:

```text
Previous period ending stock on SharePoint
→ Current period beginning stock
→ Inbound and outbound transaction control
→ Current stock balance by item and location
→ Closing inventory report
```

The first visible sheet, `ton_dau_ki`, stores the SharePoint path used to retrieve the previous period's stock. Power Query reads the `tbl_ton` table from that previous workbook and converts it into the current period's beginning inventory.

During the period, warehouse transactions are recorded in `lich_su`. The `ton` sheet calculates current stock by combining beginning stock and transaction history. The final reporting layer is shown in `bao_cao_cuoi_ki`, which summarizes beginning stock, inbound quantity, outbound quantity, and ending stock.

## Output

The workbook produces three main outputs:

1. **Beginning stock for the current period** from the previous period file.
2. **Current inventory balance** by item, specification, quantity, and storage location.
3. **Closing inventory report** showing:
   - Beginning stock
   - Inbound during the period
   - Outbound for main order
   - Outbound for over quantity
   - Ending stock

## Workbook Structure

Only the user-facing sheets are explained in this project:

| Sheet | Purpose |
|---|---|
| `ton_dau_ki` | Input SharePoint path and load beginning stock from the previous period. |
| `phieu_nhap_kho` | Enter inbound warehouse transactions. |
| `ton` | Monitor current stock balance and prepare stock movement entry fields. |
| `lich_su` | Store transaction history for warehouse movements. |
| `bao_cao_cuoi_ki` | Final inventory report for the period. |

## Project Files

```text
workbook/XNT_PLDG.xlsx          Main Excel workbook
power_query/Section1.m          Full Power Query source from Advanced Editor
power_query/*.pq                Individual query files
docs/VISIBLE_SHEETS.md          Explanation of user-facing sheets
docs/POWER_QUERY_LOGIC.md       Explanation of query logic
docs/PROCESS_OUTPUT.md          Business process and output summary
```

## How to Use

1. Open `workbook/XNT_PLDG.xlsx`.
2. Go to `ton_dau_ki`.
3. Enter the SharePoint path of the previous period workbook in the path table.
4. Refresh queries.
5. Use `phieu_nhap_kho` and `ton` to record warehouse movements.
6. Check `lich_su` for transaction records.
7. Refresh and review `bao_cao_cuoi_ki` as the final closing inventory report.

## Portfolio Summary

This project demonstrates an Excel-based warehouse inventory process automation system for period rollforward and stock reporting. It connects previous period stock data through SharePoint, standardizes warehouse transaction records, calculates current stock balance, and generates a closing inventory report for operational visibility.
