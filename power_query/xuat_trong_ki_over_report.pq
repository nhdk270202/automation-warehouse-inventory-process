shared xuat_trong_ki_over_report = let
    Source = Excel.CurrentWorkbook(){[Name="tbl_lich_su"]}[Content],
    #"Filtered Rows" = Table.SelectRows(Source, each ([loai_hoat_dong] = "XUAT") and ([loai_xuat] = "OVER")),
    #"Calculated Absolute Value" = Table.TransformColumns(#"Filtered Rows",{{"so_luong", Number.Abs, type number}}),
    #"Grouped Rows" = Table.Group(#"Calculated Absolute Value", {"style", "mo", "ten_phu_lieu", "loai_hang", "mau", "kich_thuoc", "don_vi"}, {{"so_luong", each List.Sum([so_luong]), type number}}),
    #"Added Custom" = Table.AddColumn(#"Grouped Rows", "type", each "XUẤT OVER")
in
    #"Added Custom";