-- Bảng: frontend_8ghz
-- Đổi tên cột từ v1 đến v40 theo dữ liệu đã cung cấp.

-- 1
ALTER TABLE frontend_8ghz RENAME COLUMN v1 TO RF_RHCP;
-- 2
ALTER TABLE frontend_8ghz RENAME COLUMN v2 TO RF_LHCP;
-- 3
ALTER TABLE frontend_8ghz RENAME COLUMN v3 TO RF_Low;
-- 4
ALTER TABLE frontend_8ghz RENAME COLUMN v4 TO Cryo_ColdPla;
-- 5
ALTER TABLE frontend_8ghz RENAME COLUMN v5 TO Cryo_ShieldBox;
-- 6
ALTER TABLE frontend_8ghz RENAME COLUMN v6 TO Pressure;
-- 7
ALTER TABLE frontend_8ghz RENAME COLUMN v7 TO NormalTemp_RF;
-- 8
ALTER TABLE frontend_8ghz RENAME COLUMN v8 TO NormalTemp_Noise;
-- 9
ALTER TABLE frontend_8ghz RENAME COLUMN v9 TO NormalTemp_Load;
-- 10
ALTER TABLE frontend_8ghz RENAME COLUMN v10 TO LNA_LHCP_Vg1;
-- 11
ALTER TABLE frontend_8ghz RENAME COLUMN v11 TO LNA_LHCP_Vg2;
-- 12
ALTER TABLE frontend_8ghz RENAME COLUMN v12 TO LNA_LHCP_Vg3;
-- 13
ALTER TABLE frontend_8ghz RENAME COLUMN v13 TO LNA_LHCP_Vg4;
-- 14
ALTER TABLE frontend_8ghz RENAME COLUMN v14 TO LNA_LHCP_Vd1;
-- 15
ALTER TABLE frontend_8ghz RENAME COLUMN v15 TO LNA_LHCP_Vd2;
-- 16
ALTER TABLE frontend_8ghz RENAME COLUMN v16 TO LNA_LHCP_Vd3;
-- 17
ALTER TABLE frontend_8ghz RENAME COLUMN v17 TO LNA_LHCP_Vd4;
-- 18
ALTER TABLE frontend_8ghz RENAME COLUMN v18 TO LNA_LHCP_Id1;
-- 19
ALTER TABLE frontend_8ghz RENAME COLUMN v19 TO LNA_LHCP_Id2;
-- 20
ALTER TABLE frontend_8ghz RENAME COLUMN v20 TO LNA_LHCP_Id3;
-- 21
ALTER TABLE frontend_8ghz RENAME COLUMN v21 TO LNA_LHCP_Id4;
-- 22
ALTER TABLE frontend_8ghz RENAME COLUMN v22 TO LNA_RHCP_Vg1;
-- 23
ALTER TABLE frontend_8ghz RENAME COLUMN v23 TO LNA_RHCP_Vg2;
-- 24
ALTER TABLE frontend_8ghz RENAME COLUMN v24 TO LNA_RHCP_Vg3;
-- 25
ALTER TABLE frontend_8ghz RENAME COLUMN v25 TO LNA_RHCP_Vg4;
-- 26
ALTER TABLE frontend_8ghz RENAME COLUMN v26 TO LNA_RHCP_Vd1;
-- 27
ALTER TABLE frontend_8ghz RENAME COLUMN v27 TO LNA_RHCP_Vd2;
-- 28
ALTER TABLE frontend_8ghz RENAME COLUMN v28 TO LNA_RHCP_Vd3;
-- 29
ALTER TABLE frontend_8ghz RENAME COLUMN v29 TO LNA_RHCP_Vd4;
-- 30
ALTER TABLE frontend_8ghz RENAME COLUMN v30 TO LNA_RHCP_Id1;
-- 31
ALTER TABLE frontend_8ghz RENAME COLUMN v31 TO LNA_RHCP_Id2;
-- 32
ALTER TABLE frontend_8ghz RENAME COLUMN v32 TO LNA_RHCP_Id3;
-- 33
ALTER TABLE frontend_8ghz RENAME COLUMN v33 TO LNA_RHCP_Id4;
-- 34
ALTER TABLE frontend_8ghz RENAME COLUMN v34 TO Observation_Mode;
-- 35
ALTER TABLE frontend_8ghz RENAME COLUMN v35 TO PolarizationStatus;
-- 36
ALTER TABLE frontend_8ghz RENAME COLUMN v36 TO Status_NoiseDiode;
-- 37
ALTER TABLE frontend_8ghz RENAME COLUMN v37 TO Status_PLO;
-- 38
ALTER TABLE frontend_8ghz RENAME COLUMN v38 TO Status_PCal;
-- 39
ALTER TABLE frontend_8ghz RENAME COLUMN v39 TO Status_CalChoppe;
-- 40
ALTER TABLE frontend_8ghz RENAME COLUMN v40 TO Status_FlatMirror;