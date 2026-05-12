# Visible Sheet Explanation

This document explains only the user-facing sheets in the workbook.

## 1. `ton_dau_ki`

Purpose: control the beginning inventory of the current period.

Key logic:

- The sheet contains `tbl_path`, where the SharePoint file path is entered.
- The path points to the previous period workbook.
- Power Query opens that file and reads the previous period `tbl_ton` table.
- The previous period ending stock becomes the current period beginning stock.

Important tables:

| Table | Purpose |
|---|---|
| `tbl_path` | Stores the SharePoint file path of the previous period workbook. |
| `tbl_ton_dau_ki` | Beginning stock loaded from the previous period. |

Main fields in `tbl_ton_dau_ki`:

```text
style, mo, ten_phu_lieu, loai_hang, mau, kich_thuoc,
don_vi, so_luong_ton, vi_tri_ton
```

## 2. `phieu_nhap_kho`

Purpose: input inbound warehouse transactions.

This sheet is used when new materials or accessories are received into the warehouse.

Main table:

| Table | Purpose |
|---|---|
| `tbl_nhap_kho` | Input form for inbound warehouse records. |

Main fields:

```text
style, mo, ten_phu_lieu, loai_hang, mau, kich_thuoc,
so_luong_nhap, don_vi, vi_tri_nhap, trang_thai
```

Business meaning:

```text
Inbound receipt → temporary input table → transaction history
```

## 3. `ton`

Purpose: monitor current stock balance.

This sheet combines beginning stock and warehouse transaction history to show the current available stock.

Main table:

| Table | Purpose |
|---|---|
| `tbl_ton` | Current stock balance by item and location. |

Main output fields:

```text
style, mo, ten_phu_lieu, loai_hang, mau, kich_thuoc,
don_vi, so_luong_ton, vi_tri_ton
```

The sheet also contains transaction entry fields used to record stock movement:

```text
loai_hoat_dong, loai_xuat, muc_dich_xuat, so_luong, vi_tri
```

## 4. `lich_su`

Purpose: store warehouse transaction history.

This sheet is the movement ledger of the workbook. It records inbound, outbound, and adjustment transactions.

Main table:

| Table | Purpose |
|---|---|
| `tbl_lich_su` | Historical transaction log. |

Main fields:

```text
loai_hoat_dong, loai_xuat, muc_dich_xuat, thoi_gian,
style, mo, ten_phu_lieu, loai_hang, mau, kich_thuoc,
so_luong, don_vi, vi_tri
```

Business meaning:

```text
Every stock movement should be traceable through transaction history.
```

## 5. `bao_cao_cuoi_ki`

Purpose: final inventory report for the period.

This sheet summarizes stock movement by item and calculates the closing stock position.

Main table:

| Table | Purpose |
|---|---|
| `bao_cao_cuoi_ki` | Final period inventory report. |

Main fields:

```text
style, mo, ten_phu_lieu, loai_hang, mau, kich_thuoc, don_vi,
TỒN ĐẦU KÌ, NHẬP TRONG KÌ, XUẤT CHÍNH ĐƠN, XUẤT OVER, TỒN CUỐI KÌ
```

Business meaning:

```text
Beginning stock + inbound - outbound = ending stock
```

This is the main report used to review the inventory result at the end of the period.
