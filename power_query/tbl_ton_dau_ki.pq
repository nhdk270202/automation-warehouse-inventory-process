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