shared tbl_lich_su = let
    Source = Excel.CurrentWorkbook(){[Name="tbl_lich_su"]}[Content],
    #"Renamed Columns" = Table.RenameColumns(Source,{{"vi_tri", "vi_tri_ton"}, {"so_luong", "so_luong_ton"}}),
    #"Appended Query" = Table.Combine({#"Renamed Columns", tbl_ton_dau_ki}),
    #"Removed Blank Rows" = Table.SelectRows(#"Appended Query", each not List.IsEmpty(List.RemoveMatchingItems(Record.FieldValues(_), {"", null}))),
    #"Grouped Rows" = Table.Group(#"Removed Blank Rows", {"style", "mo", "ten_phu_lieu", "loai_hang", "mau", "kich_thuoc", "don_vi", "vi_tri_ton"}, {{"so_luong_ton", each List.Sum([so_luong_ton]), type number}}),
    #"Reordered Columns" = Table.ReorderColumns(#"Grouped Rows",{"style", "mo", "ten_phu_lieu", "loai_hang", "kich_thuoc", "don_vi", "so_luong_ton", "vi_tri_ton"}),
    #"Filtered Rows" = Table.SelectRows(#"Reordered Columns", each [so_luong_ton] > 0),
    #"Sorted Rows" = Table.Sort(#"Filtered Rows",{{"style", Order.Ascending}, {"mo", Order.Ascending}, {"ten_phu_lieu", Order.Ascending}, {"loai_hang", Order.Ascending}, {"kich_thuoc", Order.Ascending}, {"don_vi", Order.Ascending}, {"so_luong_ton", Order.Ascending}})
in
    #"Sorted Rows";