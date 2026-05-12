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