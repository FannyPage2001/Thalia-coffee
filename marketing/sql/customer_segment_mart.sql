--  goal: merging the segments created from machine learning cluster into schema
--  graph created from this table:: Segment's Value, Distribution Per Store, Age, Frequency

 SELECT df.*,
  seg.segment_name
  FROM `thalia-coffee.thalia_int.df_segment` as df
  JOIN `thalia-coffee.thalia_mart.segment_full_info_view` as seg
  ON df.segment = seg.segment
