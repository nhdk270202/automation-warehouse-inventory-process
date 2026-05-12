# Process and Output

## Business Process

```text
1. Enter SharePoint path of previous period workbook
2. Refresh beginning stock query
3. Record warehouse movements during the period
4. Maintain transaction history
5. Refresh current stock balance
6. Generate closing inventory report
```

## Input

The workbook uses three main input sources:

| Input | Description |
|---|---|
| Previous period stock file | Retrieved through the SharePoint path in `ton_dau_ki`. |
| Inbound transaction form | Entered in `phieu_nhap_kho`. |
| Warehouse movement history | Stored in `lich_su`. |

## Process Logic

### Beginning Stock Rollforward

The current period does not start from a manually copied stock list. Instead, the workbook uses the SharePoint path to retrieve the previous period's `tbl_ton` table.

```text
Previous period tbl_ton → Current period tbl_ton_dau_ki
```

### Current Stock Calculation

Current stock is calculated by combining beginning stock and transaction history.

```text
tbl_ton_dau_ki + tbl_lich_su → tbl_ton
```

### Closing Report Calculation

The final report separates stock movement into clear business categories:

```text
TỒN ĐẦU KÌ
NHẬP TRONG KÌ
XUẤT CHÍNH ĐƠN
XUẤT OVER
TỒN CUỐI KÌ
```

## Output

### 1. Current Stock Balance

Output sheet: `ton`

Used to see current available stock by item and warehouse location.

### 2. Transaction History

Output sheet: `lich_su`

Used to trace warehouse movements during the period.

### 3. Closing Inventory Report

Output sheet: `bao_cao_cuoi_ki`

Used to review the final stock position at period end.

## Interview Explanation

This project is an Excel-based inventory control system for warehouse period closing. It helps the warehouse team roll forward the previous period ending stock into the current period, record warehouse movements, monitor current stock, and generate a final closing inventory report.

The most important improvement is that beginning stock is not manually rebuilt every period. The workbook uses a SharePoint path to retrieve the previous period stock table, then Power Query transforms it into current beginning inventory. This improves consistency, reduces manual copy-paste work, and gives better stock visibility for warehouse control.
