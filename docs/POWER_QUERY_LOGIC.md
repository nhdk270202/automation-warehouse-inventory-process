# Power Query Logic

This document explains the workbook query logic from the Advanced Editor.

Full query source is stored in:

```text
power_query/Section1.m
```

Individual query files are stored in:

```text
power_query/*.pq
```

## Query Flow

```text
tbl_path
→ tbl_ton_dau_ki
→ tbl_lich_su
→ tbl_ton
→ reporting queries
→ bao_cao_cuoi_ki
```

## `tbl_ton_dau_ki`

Purpose: retrieve beginning stock from the previous period workbook.

Logic:

1. Read the SharePoint path from `tbl_path`.
2. Open the previous period workbook using `Web.Contents`.
3. Read the previous period `tbl_ton` table.
4. Keep only the stock balance fields needed for beginning inventory.
5. Sort the result by item, specification, quantity, and location.

Business meaning:

```text
Previous period ending stock → Current period beginning stock
```

## `tbl_lich_su`

Purpose: build the current stock balance from transaction history and beginning stock.

Logic:

1. Read transaction history from `tbl_lich_su`.
2. Rename transaction fields into stock balance fields:
   - `vi_tri` → `vi_tri_ton`
   - `so_luong` → `so_luong_ton`
3. Append current transaction history with beginning stock.
4. Remove blank records.
5. Group records by item and storage location.
6. Sum quantity.
7. Keep only positive stock balance.
8. Sort the stock list.

Business meaning:

```text
Beginning stock + stock movements = current stock balance
```

## `ton_dau_ki_report`

Purpose: prepare beginning stock quantity for the final report.

Logic:

1. Read `tbl_ton_dau_ki`.
2. Group by item fields.
3. Sum beginning stock quantity.
4. Add report type: `TỒN ĐẦU KÌ`.

## `nhap_trong_ki_report`

Purpose: calculate inbound quantity during the current period.

Logic:

1. Read transaction history.
2. Keep records where `loai_hoat_dong` is `NHAP` or `DIEU CHINH`.
3. Group by item fields.
4. Sum quantity.
5. Add report type: `NHẬP TRONG KÌ`.

## `xuat_trong_ki_cd_report`

Purpose: calculate outbound quantity for main orders.

Logic:

1. Read transaction history.
2. Keep records where:
   - `loai_hoat_dong` = `XUAT`
   - `loai_xuat` = `CHINH_DON`
3. Convert quantity to absolute value.
4. Group by item fields.
5. Sum quantity.
6. Add report type: `XUẤT CHÍNH ĐƠN`.

## `xuat_trong_ki_over_report`

Purpose: calculate outbound quantity for over issue.

Logic:

1. Read transaction history.
2. Keep records where:
   - `loai_hoat_dong` = `XUAT`
   - `loai_xuat` = `OVER`
3. Convert quantity to absolute value.
4. Group by item fields.
5. Sum quantity.
6. Add report type: `XUẤT OVER`.

## `ton_cuoi_ki_report`

Purpose: calculate ending stock for the current period.

Logic:

1. Read transaction history.
2. Rename transaction quantity and location fields into stock balance fields.
3. Append transaction history with beginning stock.
4. Remove blank records.
5. Group by item fields.
6. Sum stock quantity.
7. Add report type: `TỒN CUỐI KÌ`.

Business meaning:

```text
Ending stock = Beginning stock + Net movement during the period
```

## `bao_cao_cuoi_ki_report`

Purpose: combine all report components into one period report dataset.

Logic:

1. Combine:
   - beginning stock report
   - inbound report
   - main-order outbound report
   - over-issue outbound report
   - ending stock report
2. Pivot the `type` column into report columns.
3. Sum quantity by report type.

## `bao_cao_cuoi_ki`

Purpose: final user-facing report output.

Logic:

1. Define the final report column structure.
2. Append the calculated report data.
3. Remove blank records.
4. Replace null quantity values with zero.

Final report columns:

```text
style, mo, ten_phu_lieu, loai_hang, mau, kich_thuoc, don_vi,
TỒN ĐẦU KÌ, NHẬP TRONG KÌ, XUẤT CHÍNH ĐƠN, XUẤT OVER, TỒN CUỐI KÌ
```
