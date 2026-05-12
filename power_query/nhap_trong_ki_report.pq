shared nhap_trong_ki_report = let
    Source = Excel.CurrentWorkbook(){[Name="tbl_lich_su"]}[Content],
    #"Filtered Rows" = Table.SelectRows(Source, each ([loai_hoat_dong] = "DIEU CHINH" or [loai_hoat_dong] = "NHAP")),
    #"Grouped Rows" = Table.Group(#"Filtered Rows", {"style", "mo", "ten_phu_lieu", "loai_hang", "mau", "kich_thuoc", "don_vi"}, {{"so_luong", each List.Sum([so_luong]), type number}}),
    #"Added Custom" = Table.AddColumn(#"Grouped Rows", "type", each "NHẬP TRONG KÌ")
in
    #"Added Custom";