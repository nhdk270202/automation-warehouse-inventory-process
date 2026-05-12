shared ton_dau_ki_report = let
    Source = Excel.CurrentWorkbook(){[Name="tbl_ton_dau_ki"]}[Content],
    #"Grouped Rows" = Table.Group(Source, {"style", "mo", "ten_phu_lieu", "loai_hang", "mau", "kich_thuoc", "don_vi"}, {{"so_luong", each List.Sum([so_luong_ton]), type number}}),
    #"Added Custom" = Table.AddColumn(#"Grouped Rows", "type", each "TỒN ĐẦU KÌ")
in
    #"Added Custom";