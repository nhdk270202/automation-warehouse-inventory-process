section Section1;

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

shared tbl_ton_dau_ki = let
    _cols = {"style", "mo", "ten_phu_lieu", "loai_hang", "mau", "kich_thuoc", "don_vi", "so_luong_ton", "vi_tri_ton"},

    _path = Excel.CurrentWorkbook(){[Name="tbl_path"]}[Content][file_path]{0},

    Source =
        if _path = null
        then #table(_cols, {})
        else Excel.Workbook(Web.Contents(_path), null, true),

    ton_table_Table =
        if _path = null
        then Source
        else Source{[Item="tbl_ton", Kind="Table"]}[Data],
    #"Removed Other Columns" = Table.SelectColumns(ton_table_Table,{"style", "mo", "ten_phu_lieu", "loai_hang", "mau", "kich_thuoc", "don_vi", "so_luong_ton", "vi_tri_ton"}),

    #"Sorted Rows" =
    Table.Sort(
        #"Removed Other Columns",
        {
            {"style", Order.Ascending},
            {"mo", Order.Ascending},
            {"ten_phu_lieu", Order.Ascending},
            {"loai_hang", Order.Ascending},
            {"mau", Order.Ascending},            
            {"kich_thuoc", Order.Ascending},
            {"don_vi", Order.Ascending},
            {"so_luong_ton", Order.Ascending},
            {"vi_tri_ton", Order.Ascending}
        }
    )
in
    #"Sorted Rows";

shared ton_dau_ki_report = let
    Source = Excel.CurrentWorkbook(){[Name="tbl_ton_dau_ki"]}[Content],
    #"Grouped Rows" = Table.Group(Source, {"style", "mo", "ten_phu_lieu", "loai_hang", "mau", "kich_thuoc", "don_vi"}, {{"so_luong", each List.Sum([so_luong_ton]), type number}}),
    #"Added Custom" = Table.AddColumn(#"Grouped Rows", "type", each "TỒN ĐẦU KÌ")
in
    #"Added Custom";

shared nhap_trong_ki_report = let
    Source = Excel.CurrentWorkbook(){[Name="tbl_lich_su"]}[Content],
    #"Filtered Rows" = Table.SelectRows(Source, each ([loai_hoat_dong] = "DIEU CHINH" or [loai_hoat_dong] = "NHAP")),
    #"Grouped Rows" = Table.Group(#"Filtered Rows", {"style", "mo", "ten_phu_lieu", "loai_hang", "mau", "kich_thuoc", "don_vi"}, {{"so_luong", each List.Sum([so_luong]), type number}}),
    #"Added Custom" = Table.AddColumn(#"Grouped Rows", "type", each "NHẬP TRONG KÌ")
in
    #"Added Custom";

shared xuat_trong_ki_cd_report = let
    Source = Excel.CurrentWorkbook(){[Name="tbl_lich_su"]}[Content],
    #"Filtered Rows" = Table.SelectRows(Source, each ([loai_hoat_dong] = "XUAT") and ([loai_xuat] = "CHINH_DON")),
    #"Calculated Absolute Value" = Table.TransformColumns(#"Filtered Rows",{{"so_luong", Number.Abs, type number}}),
    #"Grouped Rows" = Table.Group(#"Calculated Absolute Value", {"style", "mo", "ten_phu_lieu", "loai_hang", "mau", "kich_thuoc", "don_vi"}, {{"so_luong", each List.Sum([so_luong]), type number}}),
    #"Added Custom" = Table.AddColumn(#"Grouped Rows", "type", each "XUẤT CHÍNH ĐƠN")
in
    #"Added Custom";

shared xuat_trong_ki_over_report = let
    Source = Excel.CurrentWorkbook(){[Name="tbl_lich_su"]}[Content],
    #"Filtered Rows" = Table.SelectRows(Source, each ([loai_hoat_dong] = "XUAT") and ([loai_xuat] = "OVER")),
    #"Calculated Absolute Value" = Table.TransformColumns(#"Filtered Rows",{{"so_luong", Number.Abs, type number}}),
    #"Grouped Rows" = Table.Group(#"Calculated Absolute Value", {"style", "mo", "ten_phu_lieu", "loai_hang", "mau", "kich_thuoc", "don_vi"}, {{"so_luong", each List.Sum([so_luong]), type number}}),
    #"Added Custom" = Table.AddColumn(#"Grouped Rows", "type", each "XUẤT OVER")
in
    #"Added Custom";

shared ton_cuoi_ki_report = let
    Source = Excel.CurrentWorkbook(){[Name="tbl_lich_su"]}[Content],
    #"Renamed Columns" = Table.RenameColumns(Source,{{"vi_tri", "vi_tri_ton"}, {"so_luong", "so_luong_ton"}}),
    #"Appended Query" = Table.Combine({#"Renamed Columns", tbl_ton_dau_ki}),
    #"Removed Blank Rows" = Table.SelectRows(#"Appended Query", each not List.IsEmpty(List.RemoveMatchingItems(Record.FieldValues(_), {"", null}))),
    #"Grouped Rows" = Table.Group(#"Removed Blank Rows", {"style", "mo", "ten_phu_lieu", "loai_hang", "mau", "kich_thuoc", "don_vi"}, {{"so_luong", each List.Sum([so_luong_ton]), type number}}),
    #"Sorted Rows" = Table.Sort(#"Grouped Rows",{{"style", Order.Ascending}, {"mo", Order.Ascending}, {"ten_phu_lieu", Order.Ascending}, {"loai_hang", Order.Ascending}, {"kich_thuoc", Order.Ascending}, {"don_vi", Order.Ascending}}),
    #"Added Custom" = Table.AddColumn(#"Sorted Rows", "type", each "TỒN CUỐI KÌ")
in
    #"Added Custom";

shared bao_cao_cuoi_ki_report = let
    Source = Table.Combine({ton_dau_ki_report, nhap_trong_ki_report, xuat_trong_ki_cd_report, xuat_trong_ki_over_report, ton_cuoi_ki_report}),
    #"Pivoted Column" = Table.Pivot(Source, List.Distinct(Source[#"type"]), "type", "so_luong", List.Sum)
in
    #"Pivoted Column";

shared bao_cao_cuoi_ki = let
    _cols = {
        "style","mo","ten_phu_lieu","loai_hang","mau","kich_thuoc","don_vi",
        "TỒN ĐẦU KÌ","NHẬP TRONG KÌ","XUẤT CHÍNH ĐƠN","XUẤT OVER","TỒN CUỐI KÌ"
    },
    Output = #table(_cols, {}),
    #"Appended Query" = Table.Combine({Output, bao_cao_cuoi_ki_report}),
    #"Removed Blank Rows" = Table.SelectRows(#"Appended Query", each not List.IsEmpty(List.RemoveMatchingItems(Record.FieldValues(_), {"", null}))),
    #"Replaced Value" = Table.ReplaceValue(#"Removed Blank Rows",null,0,Replacer.ReplaceValue,{"TỒN ĐẦU KÌ", "NHẬP TRONG KÌ", "XUẤT CHÍNH ĐƠN", "XUẤT OVER", "TỒN CUỐI KÌ"})
in
    #"Replaced Value"
;