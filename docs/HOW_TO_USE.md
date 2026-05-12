# How to Use the Workbook

## 1. Open the Workbook

Open:

```text
workbook/XNT_PLDG.xlsx
```

## 2. Set Beginning Stock Source

Go to:

```text
ton_dau_ki
```

Enter the SharePoint path of the previous period workbook in `tbl_path`.

The query will use that path to retrieve the previous period `tbl_ton` table.

## 3. Refresh Data

Use Excel refresh to update the Power Query output.

```text
Data → Refresh All
```

## 4. Enter Inbound Transactions

Go to:

```text
phieu_nhap_kho
```

Enter inbound records in `tbl_nhap_kho`.

## 5. Review Current Stock

Go to:

```text
ton
```

Review current stock balance by item and location.

## 6. Check Transaction History

Go to:

```text
lich_su
```

Review the transaction records used to calculate stock movement.

## 7. Review Final Report

Go to:

```text
bao_cao_cuoi_ki
```

This is the final period report showing:

```text
TỒN ĐẦU KÌ
NHẬP TRONG KÌ
XUẤT CHÍNH ĐƠN
XUẤT OVER
TỒN CUỐI KÌ
```
