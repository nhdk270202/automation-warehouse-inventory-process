shared bao_cao_cuoi_ki_report = let
    Source = Table.Combine({ton_dau_ki_report, nhap_trong_ki_report, xuat_trong_ki_cd_report, xuat_trong_ki_over_report, ton_cuoi_ki_report}),
    #"Pivoted Column" = Table.Pivot(Source, List.Distinct(Source[#"type"]), "type", "so_luong", List.Sum)
in
    #"Pivoted Column";