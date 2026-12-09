\ Model gen_single_n8_s0_CADS
\ 80 variables, 788 constraints, objective constant 0.0
Minimize
 obj: + 1 t_p1 + 1 t_p2 + 1 t_p3 + 1 t_p4 + 1 t_p5 + 1 t_p6
   + 1 t_p7 + 1 t_p8 - 240 ya_A1_p1 - 240 ya_A1_p2 - 240 ya_A1_p3 - 240 ya_A1_p4
   - 240 ya_A1_p5 - 240 ya_A1_p6 - 240 ya_A1_p7 - 240 ya_A1_p8 - 300 ya_A2_p1 - 300 ya_A2_p2
   - 300 ya_A2_p3 - 300 ya_A2_p4 - 300 ya_A2_p5 - 300 ya_A2_p6 - 300 ya_A2_p7 - 300 ya_A2_p8
   - 300 ya_A3_p1 - 300 ya_A3_p2 - 300 ya_A3_p3 - 300 ya_A3_p4 - 300 ya_A3_p5 - 300 ya_A3_p6
   - 300 ya_A3_p7 - 300 ya_A3_p8 - 300 yd_D1_p1 - 300 yd_D1_p2 - 300 yd_D1_p3 - 300 yd_D1_p4
   - 300 yd_D1_p5 - 300 yd_D1_p6 - 300 yd_D1_p7 - 300 yd_D1_p8 - 340 ya_A4_p1 - 340 ya_A4_p2
   - 340 ya_A4_p3 - 340 ya_A4_p4 - 340 ya_A4_p5 - 340 ya_A4_p6 - 340 ya_A4_p7 - 340 ya_A4_p8
   - 430 yd_D2_p1 - 430 yd_D2_p2 - 430 yd_D2_p3 - 430 yd_D2_p4 - 430 yd_D2_p5 - 430 yd_D2_p6
   - 430 yd_D2_p7 - 430 yd_D2_p8 - 470 yd_D3_p1 - 470 yd_D3_p2 - 470 yd_D3_p3 - 470 yd_D3_p4
   - 470 yd_D3_p5 - 470 yd_D3_p6 - 470 yd_D3_p7 - 470 yd_D3_p8 - 520 yd_D4_p1 - 520 yd_D4_p2
   - 520 yd_D4_p3 - 520 yd_D4_p4 - 520 yd_D4_p5 - 520 yd_D4_p6 - 520 yd_D4_p7 - 520 yd_D4_p8
Subject To
 count_arr: + 1 ya_A1_p1 + 1 ya_A1_p2 + 1 ya_A1_p3 + 1 ya_A1_p4 + 1 ya_A1_p5 + 1 ya_A1_p6
   + 1 ya_A1_p7 + 1 ya_A1_p8 + 1 ya_A2_p1 + 1 ya_A2_p2 + 1 ya_A2_p3 + 1 ya_A2_p4
   + 1 ya_A2_p5 + 1 ya_A2_p6 + 1 ya_A2_p7 + 1 ya_A2_p8 + 1 ya_A3_p1 + 1 ya_A3_p2
   + 1 ya_A3_p3 + 1 ya_A3_p4 + 1 ya_A3_p5 + 1 ya_A3_p6 + 1 ya_A3_p7 + 1 ya_A3_p8
   + 1 ya_A4_p1 + 1 ya_A4_p2 + 1 ya_A4_p3 + 1 ya_A4_p4 + 1 ya_A4_p5 + 1 ya_A4_p6
   + 1 ya_A4_p7 + 1 ya_A4_p8 = 4
 count_dep: + 1 yd_D1_p1 + 1 yd_D1_p2 + 1 yd_D1_p3 + 1 yd_D1_p4 + 1 yd_D1_p5 + 1 yd_D1_p6
   + 1 yd_D1_p7 + 1 yd_D1_p8 + 1 yd_D2_p1 + 1 yd_D2_p2 + 1 yd_D2_p3 + 1 yd_D2_p4
   + 1 yd_D2_p5 + 1 yd_D2_p6 + 1 yd_D2_p7 + 1 yd_D2_p8 + 1 yd_D3_p1 + 1 yd_D3_p2
   + 1 yd_D3_p3 + 1 yd_D3_p4 + 1 yd_D3_p5 + 1 yd_D3_p6 + 1 yd_D3_p7 + 1 yd_D3_p8
   + 1 yd_D4_p1 + 1 yd_D4_p2 + 1 yd_D4_p3 + 1 yd_D4_p4 + 1 yd_D4_p5 + 1 yd_D4_p6
   + 1 yd_D4_p7 + 1 yd_D4_p8 = 4
 one_slot_A1: + 1 ya_A1_p1 + 1 ya_A1_p2 + 1 ya_A1_p3 + 1 ya_A1_p4 + 1 ya_A1_p5 + 1 ya_A1_p6
   + 1 ya_A1_p7 + 1 ya_A1_p8 = 1
 one_slot_A2: + 1 ya_A2_p1 + 1 ya_A2_p2 + 1 ya_A2_p3 + 1 ya_A2_p4 + 1 ya_A2_p5 + 1 ya_A2_p6
   + 1 ya_A2_p7 + 1 ya_A2_p8 = 1
 one_slot_A3: + 1 ya_A3_p1 + 1 ya_A3_p2 + 1 ya_A3_p3 + 1 ya_A3_p4 + 1 ya_A3_p5 + 1 ya_A3_p6
   + 1 ya_A3_p7 + 1 ya_A3_p8 = 1
 one_slot_D1: + 1 yd_D1_p1 + 1 yd_D1_p2 + 1 yd_D1_p3 + 1 yd_D1_p4 + 1 yd_D1_p5 + 1 yd_D1_p6
   + 1 yd_D1_p7 + 1 yd_D1_p8 = 1
 one_slot_A4: + 1 ya_A4_p1 + 1 ya_A4_p2 + 1 ya_A4_p3 + 1 ya_A4_p4 + 1 ya_A4_p5 + 1 ya_A4_p6
   + 1 ya_A4_p7 + 1 ya_A4_p8 = 1
 one_slot_D2: + 1 yd_D2_p1 + 1 yd_D2_p2 + 1 yd_D2_p3 + 1 yd_D2_p4 + 1 yd_D2_p5 + 1 yd_D2_p6
   + 1 yd_D2_p7 + 1 yd_D2_p8 = 1
 one_slot_D3: + 1 yd_D3_p1 + 1 yd_D3_p2 + 1 yd_D3_p3 + 1 yd_D3_p4 + 1 yd_D3_p5 + 1 yd_D3_p6
   + 1 yd_D3_p7 + 1 yd_D3_p8 = 1
 one_slot_D4: + 1 yd_D4_p1 + 1 yd_D4_p2 + 1 yd_D4_p3 + 1 yd_D4_p4 + 1 yd_D4_p5 + 1 yd_D4_p6
   + 1 yd_D4_p7 + 1 yd_D4_p8 = 1
 one_ac_p1: + 1 ya_A1_p1 + 1 ya_A2_p1 + 1 ya_A3_p1 + 1 yd_D1_p1 + 1 ya_A4_p1 + 1 yd_D2_p1
   + 1 yd_D3_p1 + 1 yd_D4_p1 = 1
 one_ac_p2: + 1 ya_A1_p2 + 1 ya_A2_p2 + 1 ya_A3_p2 + 1 yd_D1_p2 + 1 ya_A4_p2 + 1 yd_D2_p2
   + 1 yd_D3_p2 + 1 yd_D4_p2 = 1
 one_ac_p3: + 1 ya_A1_p3 + 1 ya_A2_p3 + 1 ya_A3_p3 + 1 yd_D1_p3 + 1 ya_A4_p3 + 1 yd_D2_p3
   + 1 yd_D3_p3 + 1 yd_D4_p3 = 1
 one_ac_p4: + 1 ya_A1_p4 + 1 ya_A2_p4 + 1 ya_A3_p4 + 1 yd_D1_p4 + 1 ya_A4_p4 + 1 yd_D2_p4
   + 1 yd_D3_p4 + 1 yd_D4_p4 = 1
 one_ac_p5: + 1 ya_A1_p5 + 1 ya_A2_p5 + 1 ya_A3_p5 + 1 yd_D1_p5 + 1 ya_A4_p5 + 1 yd_D2_p5
   + 1 yd_D3_p5 + 1 yd_D4_p5 = 1
 one_ac_p6: + 1 ya_A1_p6 + 1 ya_A2_p6 + 1 ya_A3_p6 + 1 yd_D1_p6 + 1 ya_A4_p6 + 1 yd_D2_p6
   + 1 yd_D3_p6 + 1 yd_D4_p6 = 1
 one_ac_p7: + 1 ya_A1_p7 + 1 ya_A2_p7 + 1 ya_A3_p7 + 1 yd_D1_p7 + 1 ya_A4_p7 + 1 yd_D2_p7
   + 1 yd_D3_p7 + 1 yd_D4_p7 = 1
 one_ac_p8: + 1 ya_A1_p8 + 1 ya_A2_p8 + 1 ya_A3_p8 + 1 yd_D1_p8 + 1 ya_A4_p8 + 1 yd_D2_p8
   + 1 yd_D3_p8 + 1 yd_D4_p8 = 1
 rwy_A1: + 1 psia_A1_R1 - 1 ya_A1_p1 - 1 ya_A1_p2 - 1 ya_A1_p3 - 1 ya_A1_p4 - 1 ya_A1_p5
   - 1 ya_A1_p6 - 1 ya_A1_p7 - 1 ya_A1_p8 = 0
 rwy_A2: + 1 psia_A2_R1 - 1 ya_A2_p1 - 1 ya_A2_p2 - 1 ya_A2_p3 - 1 ya_A2_p4 - 1 ya_A2_p5
   - 1 ya_A2_p6 - 1 ya_A2_p7 - 1 ya_A2_p8 = 0
 rwy_A3: + 1 psia_A3_R1 - 1 ya_A3_p1 - 1 ya_A3_p2 - 1 ya_A3_p3 - 1 ya_A3_p4 - 1 ya_A3_p5
   - 1 ya_A3_p6 - 1 ya_A3_p7 - 1 ya_A3_p8 = 0
 rwy_D1: + 1 psid_D1_R1 - 1 yd_D1_p1 - 1 yd_D1_p2 - 1 yd_D1_p3 - 1 yd_D1_p4 - 1 yd_D1_p5
   - 1 yd_D1_p6 - 1 yd_D1_p7 - 1 yd_D1_p8 = 0
 rwy_A4: + 1 psia_A4_R1 - 1 ya_A4_p1 - 1 ya_A4_p2 - 1 ya_A4_p3 - 1 ya_A4_p4 - 1 ya_A4_p5
   - 1 ya_A4_p6 - 1 ya_A4_p7 - 1 ya_A4_p8 = 0
 rwy_D2: + 1 psid_D2_R1 - 1 yd_D2_p1 - 1 yd_D2_p2 - 1 yd_D2_p3 - 1 yd_D2_p4 - 1 yd_D2_p5
   - 1 yd_D2_p6 - 1 yd_D2_p7 - 1 yd_D2_p8 = 0
 rwy_D3: + 1 psid_D3_R1 - 1 yd_D3_p1 - 1 yd_D3_p2 - 1 yd_D3_p3 - 1 yd_D3_p4 - 1 yd_D3_p5
   - 1 yd_D3_p6 - 1 yd_D3_p7 - 1 yd_D3_p8 = 0
 rwy_D4: + 1 psid_D4_R1 - 1 yd_D4_p1 - 1 yd_D4_p2 - 1 yd_D4_p3 - 1 yd_D4_p4 - 1 yd_D4_p5
   - 1 yd_D4_p6 - 1 yd_D4_p7 - 1 yd_D4_p8 = 0
 earliest_p1: + 1 t_p1 - 240 ya_A1_p1 - 300 ya_A2_p1 - 300 ya_A3_p1 - 300 yd_D1_p1 - 340 ya_A4_p1
   - 430 yd_D2_p1 - 470 yd_D3_p1 - 520 yd_D4_p1 >= 0
 latest_p1: + 1 t_p1 - 740 ya_A1_p1 - 800 ya_A2_p1 - 800 ya_A3_p1 - 800 yd_D1_p1 - 840 ya_A4_p1
   - 930 yd_D2_p1 - 970 yd_D3_p1 - 1020 yd_D4_p1 <= 0
 earliest_p2: + 1 t_p2 - 240 ya_A1_p2 - 300 ya_A2_p2 - 300 ya_A3_p2 - 300 yd_D1_p2 - 340 ya_A4_p2
   - 430 yd_D2_p2 - 470 yd_D3_p2 - 520 yd_D4_p2 >= 0
 latest_p2: + 1 t_p2 - 740 ya_A1_p2 - 800 ya_A2_p2 - 800 ya_A3_p2 - 800 yd_D1_p2 - 840 ya_A4_p2
   - 930 yd_D2_p2 - 970 yd_D3_p2 - 1020 yd_D4_p2 <= 0
 earliest_p3: + 1 t_p3 - 240 ya_A1_p3 - 300 ya_A2_p3 - 300 ya_A3_p3 - 300 yd_D1_p3 - 340 ya_A4_p3
   - 430 yd_D2_p3 - 470 yd_D3_p3 - 520 yd_D4_p3 >= 0
 latest_p3: + 1 t_p3 - 740 ya_A1_p3 - 800 ya_A2_p3 - 800 ya_A3_p3 - 800 yd_D1_p3 - 840 ya_A4_p3
   - 930 yd_D2_p3 - 970 yd_D3_p3 - 1020 yd_D4_p3 <= 0
 earliest_p4: + 1 t_p4 - 240 ya_A1_p4 - 300 ya_A2_p4 - 300 ya_A3_p4 - 300 yd_D1_p4 - 340 ya_A4_p4
   - 430 yd_D2_p4 - 470 yd_D3_p4 - 520 yd_D4_p4 >= 0
 latest_p4: + 1 t_p4 - 740 ya_A1_p4 - 800 ya_A2_p4 - 800 ya_A3_p4 - 800 yd_D1_p4 - 840 ya_A4_p4
   - 930 yd_D2_p4 - 970 yd_D3_p4 - 1020 yd_D4_p4 <= 0
 earliest_p5: + 1 t_p5 - 240 ya_A1_p5 - 300 ya_A2_p5 - 300 ya_A3_p5 - 300 yd_D1_p5 - 340 ya_A4_p5
   - 430 yd_D2_p5 - 470 yd_D3_p5 - 520 yd_D4_p5 >= 0
 latest_p5: + 1 t_p5 - 740 ya_A1_p5 - 800 ya_A2_p5 - 800 ya_A3_p5 - 800 yd_D1_p5 - 840 ya_A4_p5
   - 930 yd_D2_p5 - 970 yd_D3_p5 - 1020 yd_D4_p5 <= 0
 earliest_p6: + 1 t_p6 - 240 ya_A1_p6 - 300 ya_A2_p6 - 300 ya_A3_p6 - 300 yd_D1_p6 - 340 ya_A4_p6
   - 430 yd_D2_p6 - 470 yd_D3_p6 - 520 yd_D4_p6 >= 0
 latest_p6: + 1 t_p6 - 740 ya_A1_p6 - 800 ya_A2_p6 - 800 ya_A3_p6 - 800 yd_D1_p6 - 840 ya_A4_p6
   - 930 yd_D2_p6 - 970 yd_D3_p6 - 1020 yd_D4_p6 <= 0
 earliest_p7: + 1 t_p7 - 240 ya_A1_p7 - 300 ya_A2_p7 - 300 ya_A3_p7 - 300 yd_D1_p7 - 340 ya_A4_p7
   - 430 yd_D2_p7 - 470 yd_D3_p7 - 520 yd_D4_p7 >= 0
 latest_p7: + 1 t_p7 - 740 ya_A1_p7 - 800 ya_A2_p7 - 800 ya_A3_p7 - 800 yd_D1_p7 - 840 ya_A4_p7
   - 930 yd_D2_p7 - 970 yd_D3_p7 - 1020 yd_D4_p7 <= 0
 earliest_p8: + 1 t_p8 - 240 ya_A1_p8 - 300 ya_A2_p8 - 300 ya_A3_p8 - 300 yd_D1_p8 - 340 ya_A4_p8
   - 430 yd_D2_p8 - 470 yd_D3_p8 - 520 yd_D4_p8 >= 0
 latest_p8: + 1 t_p8 - 740 ya_A1_p8 - 800 ya_A2_p8 - 800 ya_A3_p8 - 800 yd_D1_p8 - 840 ya_A4_p8
   - 930 yd_D2_p8 - 970 yd_D3_p8 - 1020 yd_D4_p8 <= 0
 max_shift_A1: + 1 ya_A1_p1 + 1 ya_A1_p2 + 1 ya_A1_p3 + 1 ya_A1_p4 = 1
 max_shift_A2: + 1 ya_A2_p1 + 1 ya_A2_p2 + 1 ya_A2_p3 + 1 ya_A2_p4 + 1 ya_A2_p5 = 1
 max_shift_A3: + 1 ya_A3_p1 + 1 ya_A3_p2 + 1 ya_A3_p3 + 1 ya_A3_p4 + 1 ya_A3_p5 + 1 ya_A3_p6 = 1
 max_shift_D1: + 1 yd_D1_p1 + 1 yd_D1_p2 + 1 yd_D1_p3 + 1 yd_D1_p4 + 1 yd_D1_p5 + 1 yd_D1_p6
   + 1 yd_D1_p7 = 1
 max_shift_A4: + 1 ya_A4_p2 + 1 ya_A4_p3 + 1 ya_A4_p4 + 1 ya_A4_p5 + 1 ya_A4_p6 + 1 ya_A4_p7
   + 1 ya_A4_p8 = 1
 max_shift_D2: + 1 yd_D2_p3 + 1 yd_D2_p4 + 1 yd_D2_p5 + 1 yd_D2_p6 + 1 yd_D2_p7 + 1 yd_D2_p8 = 1
 max_shift_D3: + 1 yd_D3_p4 + 1 yd_D3_p5 + 1 yd_D3_p6 + 1 yd_D3_p7 + 1 yd_D3_p8 = 1
 max_shift_D4: + 1 yd_D4_p5 + 1 yd_D4_p6 + 1 yd_D4_p7 + 1 yd_D4_p8 = 1
 sep_AA_p2_q1_A1_A2: + 1 t_p2 - 1 t_p1 - 145 ya_A1_p2 - 145 ya_A2_p1 >= -145
 sep_AA_p2_q1_A1_A3: + 1 t_p2 - 1 t_p1 - 87 ya_A1_p2 - 87 ya_A3_p1 >= -87
 sep_DA_p2_q1_A1_D1: + 1 t_p2 - 1 t_p1 - 112 ya_A1_p2 - 112 yd_D1_p1 >= -112
 sep_AA_p2_q1_A2_A1: + 1 t_p2 - 1 t_p1 - 76 ya_A2_p2 - 76 ya_A1_p1 >= -76
 sep_AA_p2_q1_A2_A3: + 1 t_p2 - 1 t_p1 - 76 ya_A2_p2 - 76 ya_A3_p1 >= -76
 sep_DA_p2_q1_A2_D1: + 1 t_p2 - 1 t_p1 - 99 ya_A2_p2 - 99 yd_D1_p1 >= -99
 sep_AA_p2_q1_A3_A1: + 1 t_p2 - 1 t_p1 - 87 ya_A3_p2 - 87 ya_A1_p1 >= -87
 sep_AA_p2_q1_A3_A2: + 1 t_p2 - 1 t_p1 - 145 ya_A3_p2 - 145 ya_A2_p1 >= -145
 sep_DA_p2_q1_A3_D1: + 1 t_p2 - 1 t_p1 - 112 ya_A3_p2 - 112 yd_D1_p1 >= -112
 sep_AD_p2_q1_D1_A1: + 1 t_p2 - 1 t_p1 - 60 yd_D1_p2 - 60 ya_A1_p1 >= -60
 sep_AD_p2_q1_D1_A2: + 1 t_p2 - 1 t_p1 - 60 yd_D1_p2 - 60 ya_A2_p1 >= -60
 sep_AD_p2_q1_D1_A3: + 1 t_p2 - 1 t_p1 - 60 yd_D1_p2 - 60 ya_A3_p1 >= -60
 sep_AA_p2_q1_A4_A1: + 1 t_p2 - 1 t_p1 - 76 ya_A4_p2 - 76 ya_A1_p1 >= -76
 sep_AA_p2_q1_A4_A2: + 1 t_p2 - 1 t_p1 - 101 ya_A4_p2 - 101 ya_A2_p1 >= -101
 sep_AA_p2_q1_A4_A3: + 1 t_p2 - 1 t_p1 - 76 ya_A4_p2 - 76 ya_A3_p1 >= -76
 sep_DA_p2_q1_A4_D1: + 1 t_p2 - 1 t_p1 - 99 ya_A4_p2 - 99 yd_D1_p1 >= -99
 sep_AA_p3_q2_A1_A2: + 1 t_p3 - 1 t_p2 - 145 ya_A1_p3 - 145 ya_A2_p2 >= -145
 sep_AA_p3_q2_A1_A3: + 1 t_p3 - 1 t_p2 - 87 ya_A1_p3 - 87 ya_A3_p2 >= -87
 sep_DA_p3_q2_A1_D1: + 1 t_p3 - 1 t_p2 - 112 ya_A1_p3 - 112 yd_D1_p2 >= -112
 sep_AA_p3_q2_A1_A4: + 1 t_p3 - 1 t_p2 - 145 ya_A1_p3 - 145 ya_A4_p2 >= -145
 sep_AA_p3_q2_A2_A1: + 1 t_p3 - 1 t_p2 - 76 ya_A2_p3 - 76 ya_A1_p2 >= -76
 sep_AA_p3_q2_A2_A3: + 1 t_p3 - 1 t_p2 - 76 ya_A2_p3 - 76 ya_A3_p2 >= -76
 sep_DA_p3_q2_A2_D1: + 1 t_p3 - 1 t_p2 - 99 ya_A2_p3 - 99 yd_D1_p2 >= -99
 sep_AA_p3_q2_A2_A4: + 1 t_p3 - 1 t_p2 - 101 ya_A2_p3 - 101 ya_A4_p2 >= -101
 sep_AA_p3_q2_A3_A1: + 1 t_p3 - 1 t_p2 - 87 ya_A3_p3 - 87 ya_A1_p2 >= -87
 sep_AA_p3_q2_A3_A2: + 1 t_p3 - 1 t_p2 - 145 ya_A3_p3 - 145 ya_A2_p2 >= -145
 sep_DA_p3_q2_A3_D1: + 1 t_p3 - 1 t_p2 - 112 ya_A3_p3 - 112 yd_D1_p2 >= -112
 sep_AA_p3_q2_A3_A4: + 1 t_p3 - 1 t_p2 - 145 ya_A3_p3 - 145 ya_A4_p2 >= -145
 sep_AD_p3_q2_D1_A1: + 1 t_p3 - 1 t_p2 - 60 yd_D1_p3 - 60 ya_A1_p2 >= -60
 sep_AD_p3_q2_D1_A2: + 1 t_p3 - 1 t_p2 - 60 yd_D1_p3 - 60 ya_A2_p2 >= -60
 sep_AD_p3_q2_D1_A3: + 1 t_p3 - 1 t_p2 - 60 yd_D1_p3 - 60 ya_A3_p2 >= -60
 sep_AD_p3_q2_D1_A4: + 1 t_p3 - 1 t_p2 - 60 yd_D1_p3 - 60 ya_A4_p2 >= -60
 sep_AA_p3_q2_A4_A1: + 1 t_p3 - 1 t_p2 - 76 ya_A4_p3 - 76 ya_A1_p2 >= -76
 sep_AA_p3_q2_A4_A2: + 1 t_p3 - 1 t_p2 - 101 ya_A4_p3 - 101 ya_A2_p2 >= -101
 sep_AA_p3_q2_A4_A3: + 1 t_p3 - 1 t_p2 - 76 ya_A4_p3 - 76 ya_A3_p2 >= -76
 sep_DA_p3_q2_A4_D1: + 1 t_p3 - 1 t_p2 - 99 ya_A4_p3 - 99 yd_D1_p2 >= -99
 sep_AD_p3_q2_D2_A1: + 1 t_p3 - 1 t_p2 - 60 yd_D2_p3 - 60 ya_A1_p2 >= -60
 sep_AD_p3_q2_D2_A2: + 1 t_p3 - 1 t_p2 - 60 yd_D2_p3 - 60 ya_A2_p2 >= -60
 sep_AD_p3_q2_D2_A3: + 1 t_p3 - 1 t_p2 - 60 yd_D2_p3 - 60 ya_A3_p2 >= -60
 sep_DD_p3_q2_D2_D1: + 1 t_p3 - 1 t_p2 - 60 yd_D2_p3 - 60 yd_D1_p2 >= -60
 sep_AD_p3_q2_D2_A4: + 1 t_p3 - 1 t_p2 - 60 yd_D2_p3 - 60 ya_A4_p2 >= -60
 sep_AA_p3_q1_A1_A2: + 1 t_p3 - 1 t_p1 - 145 ya_A1_p3 - 145 ya_A2_p1 >= -145
 sep_AA_p3_q1_A1_A3: + 1 t_p3 - 1 t_p1 - 87 ya_A1_p3 - 87 ya_A3_p1 >= -87
 sep_DA_p3_q1_A1_D1: + 1 t_p3 - 1 t_p1 - 112 ya_A1_p3 - 112 yd_D1_p1 >= -112
 sep_AA_p3_q1_A2_A1: + 1 t_p3 - 1 t_p1 - 76 ya_A2_p3 - 76 ya_A1_p1 >= -76
 sep_AA_p3_q1_A2_A3: + 1 t_p3 - 1 t_p1 - 76 ya_A2_p3 - 76 ya_A3_p1 >= -76
 sep_DA_p3_q1_A2_D1: + 1 t_p3 - 1 t_p1 - 99 ya_A2_p3 - 99 yd_D1_p1 >= -99
 sep_AA_p3_q1_A3_A1: + 1 t_p3 - 1 t_p1 - 87 ya_A3_p3 - 87 ya_A1_p1 >= -87
 sep_AA_p3_q1_A3_A2: + 1 t_p3 - 1 t_p1 - 145 ya_A3_p3 - 145 ya_A2_p1 >= -145
 sep_DA_p3_q1_A3_D1: + 1 t_p3 - 1 t_p1 - 112 ya_A3_p3 - 112 yd_D1_p1 >= -112
 sep_AD_p3_q1_D1_A1: + 1 t_p3 - 1 t_p1 - 60 yd_D1_p3 - 60 ya_A1_p1 >= -60
 sep_AD_p3_q1_D1_A2: + 1 t_p3 - 1 t_p1 - 60 yd_D1_p3 - 60 ya_A2_p1 >= -60
 sep_AD_p3_q1_D1_A3: + 1 t_p3 - 1 t_p1 - 60 yd_D1_p3 - 60 ya_A3_p1 >= -60
 sep_AA_p3_q1_A4_A1: + 1 t_p3 - 1 t_p1 - 76 ya_A4_p3 - 76 ya_A1_p1 >= -76
 sep_AA_p3_q1_A4_A2: + 1 t_p3 - 1 t_p1 - 101 ya_A4_p3 - 101 ya_A2_p1 >= -101
 sep_AA_p3_q1_A4_A3: + 1 t_p3 - 1 t_p1 - 76 ya_A4_p3 - 76 ya_A3_p1 >= -76
 sep_DA_p3_q1_A4_D1: + 1 t_p3 - 1 t_p1 - 99 ya_A4_p3 - 99 yd_D1_p1 >= -99
 sep_AD_p3_q1_D2_A1: + 1 t_p3 - 1 t_p1 - 60 yd_D2_p3 - 60 ya_A1_p1 >= -60
 sep_AD_p3_q1_D2_A2: + 1 t_p3 - 1 t_p1 - 60 yd_D2_p3 - 60 ya_A2_p1 >= -60
 sep_AD_p3_q1_D2_A3: + 1 t_p3 - 1 t_p1 - 60 yd_D2_p3 - 60 ya_A3_p1 >= -60
 sep_DD_p3_q1_D2_D1: + 1 t_p3 - 1 t_p1 - 60 yd_D2_p3 - 60 yd_D1_p1 >= -60
 sep_AA_p4_q3_A1_A2: + 1 t_p4 - 1 t_p3 - 145 ya_A1_p4 - 145 ya_A2_p3 >= -145
 sep_AA_p4_q3_A1_A3: + 1 t_p4 - 1 t_p3 - 87 ya_A1_p4 - 87 ya_A3_p3 >= -87
 sep_DA_p4_q3_A1_D1: + 1 t_p4 - 1 t_p3 - 112 ya_A1_p4 - 112 yd_D1_p3 >= -112
 sep_AA_p4_q3_A1_A4: + 1 t_p4 - 1 t_p3 - 145 ya_A1_p4 - 145 ya_A4_p3 >= -145
 sep_DA_p4_q3_A1_D2: + 1 t_p4 - 1 t_p3 - 112 ya_A1_p4 - 112 yd_D2_p3 >= -112
 sep_AA_p4_q3_A2_A1: + 1 t_p4 - 1 t_p3 - 76 ya_A2_p4 - 76 ya_A1_p3 >= -76
 sep_AA_p4_q3_A2_A3: + 1 t_p4 - 1 t_p3 - 76 ya_A2_p4 - 76 ya_A3_p3 >= -76
 sep_DA_p4_q3_A2_D1: + 1 t_p4 - 1 t_p3 - 99 ya_A2_p4 - 99 yd_D1_p3 >= -99
 sep_AA_p4_q3_A2_A4: + 1 t_p4 - 1 t_p3 - 101 ya_A2_p4 - 101 ya_A4_p3 >= -101
 sep_DA_p4_q3_A2_D2: + 1 t_p4 - 1 t_p3 - 99 ya_A2_p4 - 99 yd_D2_p3 >= -99
 sep_AA_p4_q3_A3_A1: + 1 t_p4 - 1 t_p3 - 87 ya_A3_p4 - 87 ya_A1_p3 >= -87
 sep_AA_p4_q3_A3_A2: + 1 t_p4 - 1 t_p3 - 145 ya_A3_p4 - 145 ya_A2_p3 >= -145
 sep_DA_p4_q3_A3_D1: + 1 t_p4 - 1 t_p3 - 112 ya_A3_p4 - 112 yd_D1_p3 >= -112
 sep_AA_p4_q3_A3_A4: + 1 t_p4 - 1 t_p3 - 145 ya_A3_p4 - 145 ya_A4_p3 >= -145
 sep_DA_p4_q3_A3_D2: + 1 t_p4 - 1 t_p3 - 112 ya_A3_p4 - 112 yd_D2_p3 >= -112
 sep_AD_p4_q3_D1_A1: + 1 t_p4 - 1 t_p3 - 60 yd_D1_p4 - 60 ya_A1_p3 >= -60
 sep_AD_p4_q3_D1_A2: + 1 t_p4 - 1 t_p3 - 60 yd_D1_p4 - 60 ya_A2_p3 >= -60
 sep_AD_p4_q3_D1_A3: + 1 t_p4 - 1 t_p3 - 60 yd_D1_p4 - 60 ya_A3_p3 >= -60
 sep_AD_p4_q3_D1_A4: + 1 t_p4 - 1 t_p3 - 60 yd_D1_p4 - 60 ya_A4_p3 >= -60
 sep_DD_p4_q3_D1_D2: + 1 t_p4 - 1 t_p3 - 60 yd_D1_p4 - 60 yd_D2_p3 >= -60
 sep_AA_p4_q3_A4_A1: + 1 t_p4 - 1 t_p3 - 76 ya_A4_p4 - 76 ya_A1_p3 >= -76
 sep_AA_p4_q3_A4_A2: + 1 t_p4 - 1 t_p3 - 101 ya_A4_p4 - 101 ya_A2_p3 >= -101
 sep_AA_p4_q3_A4_A3: + 1 t_p4 - 1 t_p3 - 76 ya_A4_p4 - 76 ya_A3_p3 >= -76
 sep_DA_p4_q3_A4_D1: + 1 t_p4 - 1 t_p3 - 99 ya_A4_p4 - 99 yd_D1_p3 >= -99
 sep_DA_p4_q3_A4_D2: + 1 t_p4 - 1 t_p3 - 99 ya_A4_p4 - 99 yd_D2_p3 >= -99
 sep_AD_p4_q3_D2_A1: + 1 t_p4 - 1 t_p3 - 60 yd_D2_p4 - 60 ya_A1_p3 >= -60
 sep_AD_p4_q3_D2_A2: + 1 t_p4 - 1 t_p3 - 60 yd_D2_p4 - 60 ya_A2_p3 >= -60
 sep_AD_p4_q3_D2_A3: + 1 t_p4 - 1 t_p3 - 60 yd_D2_p4 - 60 ya_A3_p3 >= -60
 sep_DD_p4_q3_D2_D1: + 1 t_p4 - 1 t_p3 - 60 yd_D2_p4 - 60 yd_D1_p3 >= -60
 sep_AD_p4_q3_D2_A4: + 1 t_p4 - 1 t_p3 - 60 yd_D2_p4 - 60 ya_A4_p3 >= -60
 sep_AD_p4_q3_D3_A1: + 1 t_p4 - 1 t_p3 - 60 yd_D3_p4 - 60 ya_A1_p3 >= -60
 sep_AD_p4_q3_D3_A2: + 1 t_p4 - 1 t_p3 - 60 yd_D3_p4 - 60 ya_A2_p3 >= -60
 sep_AD_p4_q3_D3_A3: + 1 t_p4 - 1 t_p3 - 60 yd_D3_p4 - 60 ya_A3_p3 >= -60
 sep_DD_p4_q3_D3_D1: + 1 t_p4 - 1 t_p3 - 60 yd_D3_p4 - 60 yd_D1_p3 >= -60
 sep_AD_p4_q3_D3_A4: + 1 t_p4 - 1 t_p3 - 60 yd_D3_p4 - 60 ya_A4_p3 >= -60
 sep_DD_p4_q3_D3_D2: + 1 t_p4 - 1 t_p3 - 60 yd_D3_p4 - 60 yd_D2_p3 >= -60
 sep_AA_p4_q2_A1_A2: + 1 t_p4 - 1 t_p2 - 145 ya_A1_p4 - 145 ya_A2_p2 >= -145
 sep_AA_p4_q2_A1_A3: + 1 t_p4 - 1 t_p2 - 87 ya_A1_p4 - 87 ya_A3_p2 >= -87
 sep_DA_p4_q2_A1_D1: + 1 t_p4 - 1 t_p2 - 112 ya_A1_p4 - 112 yd_D1_p2 >= -112
 sep_AA_p4_q2_A1_A4: + 1 t_p4 - 1 t_p2 - 145 ya_A1_p4 - 145 ya_A4_p2 >= -145
 sep_AA_p4_q2_A2_A1: + 1 t_p4 - 1 t_p2 - 76 ya_A2_p4 - 76 ya_A1_p2 >= -76
 sep_AA_p4_q2_A2_A3: + 1 t_p4 - 1 t_p2 - 76 ya_A2_p4 - 76 ya_A3_p2 >= -76
 sep_DA_p4_q2_A2_D1: + 1 t_p4 - 1 t_p2 - 99 ya_A2_p4 - 99 yd_D1_p2 >= -99
 sep_AA_p4_q2_A2_A4: + 1 t_p4 - 1 t_p2 - 101 ya_A2_p4 - 101 ya_A4_p2 >= -101
 sep_AA_p4_q2_A3_A1: + 1 t_p4 - 1 t_p2 - 87 ya_A3_p4 - 87 ya_A1_p2 >= -87
 sep_AA_p4_q2_A3_A2: + 1 t_p4 - 1 t_p2 - 145 ya_A3_p4 - 145 ya_A2_p2 >= -145
 sep_DA_p4_q2_A3_D1: + 1 t_p4 - 1 t_p2 - 112 ya_A3_p4 - 112 yd_D1_p2 >= -112
 sep_AA_p4_q2_A3_A4: + 1 t_p4 - 1 t_p2 - 145 ya_A3_p4 - 145 ya_A4_p2 >= -145
 sep_AD_p4_q2_D1_A1: + 1 t_p4 - 1 t_p2 - 60 yd_D1_p4 - 60 ya_A1_p2 >= -60
 sep_AD_p4_q2_D1_A2: + 1 t_p4 - 1 t_p2 - 60 yd_D1_p4 - 60 ya_A2_p2 >= -60
 sep_AD_p4_q2_D1_A3: + 1 t_p4 - 1 t_p2 - 60 yd_D1_p4 - 60 ya_A3_p2 >= -60
 sep_AD_p4_q2_D1_A4: + 1 t_p4 - 1 t_p2 - 60 yd_D1_p4 - 60 ya_A4_p2 >= -60
 sep_AA_p4_q2_A4_A1: + 1 t_p4 - 1 t_p2 - 76 ya_A4_p4 - 76 ya_A1_p2 >= -76
 sep_AA_p4_q2_A4_A2: + 1 t_p4 - 1 t_p2 - 101 ya_A4_p4 - 101 ya_A2_p2 >= -101
 sep_AA_p4_q2_A4_A3: + 1 t_p4 - 1 t_p2 - 76 ya_A4_p4 - 76 ya_A3_p2 >= -76
 sep_DA_p4_q2_A4_D1: + 1 t_p4 - 1 t_p2 - 99 ya_A4_p4 - 99 yd_D1_p2 >= -99
 sep_AD_p4_q2_D2_A1: + 1 t_p4 - 1 t_p2 - 60 yd_D2_p4 - 60 ya_A1_p2 >= -60
 sep_AD_p4_q2_D2_A2: + 1 t_p4 - 1 t_p2 - 60 yd_D2_p4 - 60 ya_A2_p2 >= -60
 sep_AD_p4_q2_D2_A3: + 1 t_p4 - 1 t_p2 - 60 yd_D2_p4 - 60 ya_A3_p2 >= -60
 sep_DD_p4_q2_D2_D1: + 1 t_p4 - 1 t_p2 - 60 yd_D2_p4 - 60 yd_D1_p2 >= -60
 sep_AD_p4_q2_D2_A4: + 1 t_p4 - 1 t_p2 - 60 yd_D2_p4 - 60 ya_A4_p2 >= -60
 sep_AD_p4_q2_D3_A1: + 1 t_p4 - 1 t_p2 - 60 yd_D3_p4 - 60 ya_A1_p2 >= -60
 sep_AD_p4_q2_D3_A2: + 1 t_p4 - 1 t_p2 - 60 yd_D3_p4 - 60 ya_A2_p2 >= -60
 sep_AD_p4_q2_D3_A3: + 1 t_p4 - 1 t_p2 - 60 yd_D3_p4 - 60 ya_A3_p2 >= -60
 sep_DD_p4_q2_D3_D1: + 1 t_p4 - 1 t_p2 - 60 yd_D3_p4 - 60 yd_D1_p2 >= -60
 sep_AD_p4_q2_D3_A4: + 1 t_p4 - 1 t_p2 - 60 yd_D3_p4 - 60 ya_A4_p2 >= -60
 sep_AA_p4_q1_A1_A2: + 1 t_p4 - 1 t_p1 - 145 ya_A1_p4 - 145 ya_A2_p1 >= -145
 sep_AA_p4_q1_A1_A3: + 1 t_p4 - 1 t_p1 - 87 ya_A1_p4 - 87 ya_A3_p1 >= -87
 sep_DA_p4_q1_A1_D1: + 1 t_p4 - 1 t_p1 - 112 ya_A1_p4 - 112 yd_D1_p1 >= -112
 sep_AA_p4_q1_A2_A1: + 1 t_p4 - 1 t_p1 - 76 ya_A2_p4 - 76 ya_A1_p1 >= -76
 sep_AA_p4_q1_A2_A3: + 1 t_p4 - 1 t_p1 - 76 ya_A2_p4 - 76 ya_A3_p1 >= -76
 sep_DA_p4_q1_A2_D1: + 1 t_p4 - 1 t_p1 - 99 ya_A2_p4 - 99 yd_D1_p1 >= -99
 sep_AA_p4_q1_A3_A1: + 1 t_p4 - 1 t_p1 - 87 ya_A3_p4 - 87 ya_A1_p1 >= -87
 sep_AA_p4_q1_A3_A2: + 1 t_p4 - 1 t_p1 - 145 ya_A3_p4 - 145 ya_A2_p1 >= -145
 sep_DA_p4_q1_A3_D1: + 1 t_p4 - 1 t_p1 - 112 ya_A3_p4 - 112 yd_D1_p1 >= -112
 sep_AD_p4_q1_D1_A1: + 1 t_p4 - 1 t_p1 - 60 yd_D1_p4 - 60 ya_A1_p1 >= -60
 sep_AD_p4_q1_D1_A2: + 1 t_p4 - 1 t_p1 - 60 yd_D1_p4 - 60 ya_A2_p1 >= -60
 sep_AD_p4_q1_D1_A3: + 1 t_p4 - 1 t_p1 - 60 yd_D1_p4 - 60 ya_A3_p1 >= -60
 sep_AA_p4_q1_A4_A1: + 1 t_p4 - 1 t_p1 - 76 ya_A4_p4 - 76 ya_A1_p1 >= -76
 sep_AA_p4_q1_A4_A2: + 1 t_p4 - 1 t_p1 - 101 ya_A4_p4 - 101 ya_A2_p1 >= -101
 sep_AA_p4_q1_A4_A3: + 1 t_p4 - 1 t_p1 - 76 ya_A4_p4 - 76 ya_A3_p1 >= -76
 sep_DA_p4_q1_A4_D1: + 1 t_p4 - 1 t_p1 - 99 ya_A4_p4 - 99 yd_D1_p1 >= -99
 sep_AD_p4_q1_D2_A1: + 1 t_p4 - 1 t_p1 - 60 yd_D2_p4 - 60 ya_A1_p1 >= -60
 sep_AD_p4_q1_D2_A2: + 1 t_p4 - 1 t_p1 - 60 yd_D2_p4 - 60 ya_A2_p1 >= -60
 sep_AD_p4_q1_D2_A3: + 1 t_p4 - 1 t_p1 - 60 yd_D2_p4 - 60 ya_A3_p1 >= -60
 sep_DD_p4_q1_D2_D1: + 1 t_p4 - 1 t_p1 - 60 yd_D2_p4 - 60 yd_D1_p1 >= -60
 sep_AD_p4_q1_D3_A1: + 1 t_p4 - 1 t_p1 - 60 yd_D3_p4 - 60 ya_A1_p1 >= -60
 sep_AD_p4_q1_D3_A2: + 1 t_p4 - 1 t_p1 - 60 yd_D3_p4 - 60 ya_A2_p1 >= -60
 sep_AD_p4_q1_D3_A3: + 1 t_p4 - 1 t_p1 - 60 yd_D3_p4 - 60 ya_A3_p1 >= -60
 sep_DD_p4_q1_D3_D1: + 1 t_p4 - 1 t_p1 - 60 yd_D3_p4 - 60 yd_D1_p1 >= -60
 sep_AA_p5_q4_A2_A1: + 1 t_p5 - 1 t_p4 - 76 ya_A2_p5 - 76 ya_A1_p4 >= -76
 sep_AA_p5_q4_A2_A3: + 1 t_p5 - 1 t_p4 - 76 ya_A2_p5 - 76 ya_A3_p4 >= -76
 sep_DA_p5_q4_A2_D1: + 1 t_p5 - 1 t_p4 - 99 ya_A2_p5 - 99 yd_D1_p4 >= -99
 sep_AA_p5_q4_A2_A4: + 1 t_p5 - 1 t_p4 - 101 ya_A2_p5 - 101 ya_A4_p4 >= -101
 sep_DA_p5_q4_A2_D2: + 1 t_p5 - 1 t_p4 - 99 ya_A2_p5 - 99 yd_D2_p4 >= -99
 sep_DA_p5_q4_A2_D3: + 1 t_p5 - 1 t_p4 - 99 ya_A2_p5 - 99 yd_D3_p4 >= -99
 sep_AA_p5_q4_A3_A1: + 1 t_p5 - 1 t_p4 - 87 ya_A3_p5 - 87 ya_A1_p4 >= -87
 sep_AA_p5_q4_A3_A2: + 1 t_p5 - 1 t_p4 - 145 ya_A3_p5 - 145 ya_A2_p4 >= -145
 sep_DA_p5_q4_A3_D1: + 1 t_p5 - 1 t_p4 - 112 ya_A3_p5 - 112 yd_D1_p4 >= -112
 sep_AA_p5_q4_A3_A4: + 1 t_p5 - 1 t_p4 - 145 ya_A3_p5 - 145 ya_A4_p4 >= -145
 sep_DA_p5_q4_A3_D2: + 1 t_p5 - 1 t_p4 - 112 ya_A3_p5 - 112 yd_D2_p4 >= -112
 sep_DA_p5_q4_A3_D3: + 1 t_p5 - 1 t_p4 - 112 ya_A3_p5 - 112 yd_D3_p4 >= -112
 sep_AD_p5_q4_D1_A1: + 1 t_p5 - 1 t_p4 - 60 yd_D1_p5 - 60 ya_A1_p4 >= -60
 sep_AD_p5_q4_D1_A2: + 1 t_p5 - 1 t_p4 - 60 yd_D1_p5 - 60 ya_A2_p4 >= -60
 sep_AD_p5_q4_D1_A3: + 1 t_p5 - 1 t_p4 - 60 yd_D1_p5 - 60 ya_A3_p4 >= -60
 sep_AD_p5_q4_D1_A4: + 1 t_p5 - 1 t_p4 - 60 yd_D1_p5 - 60 ya_A4_p4 >= -60
 sep_DD_p5_q4_D1_D2: + 1 t_p5 - 1 t_p4 - 60 yd_D1_p5 - 60 yd_D2_p4 >= -60
 sep_DD_p5_q4_D1_D3: + 1 t_p5 - 1 t_p4 - 60 yd_D1_p5 - 60 yd_D3_p4 >= -60
 sep_AA_p5_q4_A4_A1: + 1 t_p5 - 1 t_p4 - 76 ya_A4_p5 - 76 ya_A1_p4 >= -76
 sep_AA_p5_q4_A4_A2: + 1 t_p5 - 1 t_p4 - 101 ya_A4_p5 - 101 ya_A2_p4 >= -101
 sep_AA_p5_q4_A4_A3: + 1 t_p5 - 1 t_p4 - 76 ya_A4_p5 - 76 ya_A3_p4 >= -76
 sep_DA_p5_q4_A4_D1: + 1 t_p5 - 1 t_p4 - 99 ya_A4_p5 - 99 yd_D1_p4 >= -99
 sep_DA_p5_q4_A4_D2: + 1 t_p5 - 1 t_p4 - 99 ya_A4_p5 - 99 yd_D2_p4 >= -99
 sep_DA_p5_q4_A4_D3: + 1 t_p5 - 1 t_p4 - 99 ya_A4_p5 - 99 yd_D3_p4 >= -99
 sep_AD_p5_q4_D2_A1: + 1 t_p5 - 1 t_p4 - 60 yd_D2_p5 - 60 ya_A1_p4 >= -60
 sep_AD_p5_q4_D2_A2: + 1 t_p5 - 1 t_p4 - 60 yd_D2_p5 - 60 ya_A2_p4 >= -60
 sep_AD_p5_q4_D2_A3: + 1 t_p5 - 1 t_p4 - 60 yd_D2_p5 - 60 ya_A3_p4 >= -60
 sep_DD_p5_q4_D2_D1: + 1 t_p5 - 1 t_p4 - 60 yd_D2_p5 - 60 yd_D1_p4 >= -60
 sep_AD_p5_q4_D2_A4: + 1 t_p5 - 1 t_p4 - 60 yd_D2_p5 - 60 ya_A4_p4 >= -60
 sep_DD_p5_q4_D2_D3: + 1 t_p5 - 1 t_p4 - 60 yd_D2_p5 - 60 yd_D3_p4 >= -60
 sep_AD_p5_q4_D3_A1: + 1 t_p5 - 1 t_p4 - 60 yd_D3_p5 - 60 ya_A1_p4 >= -60
 sep_AD_p5_q4_D3_A2: + 1 t_p5 - 1 t_p4 - 60 yd_D3_p5 - 60 ya_A2_p4 >= -60
 sep_AD_p5_q4_D3_A3: + 1 t_p5 - 1 t_p4 - 60 yd_D3_p5 - 60 ya_A3_p4 >= -60
 sep_DD_p5_q4_D3_D1: + 1 t_p5 - 1 t_p4 - 60 yd_D3_p5 - 60 yd_D1_p4 >= -60
 sep_AD_p5_q4_D3_A4: + 1 t_p5 - 1 t_p4 - 60 yd_D3_p5 - 60 ya_A4_p4 >= -60
 sep_DD_p5_q4_D3_D2: + 1 t_p5 - 1 t_p4 - 60 yd_D3_p5 - 60 yd_D2_p4 >= -60
 sep_AD_p5_q4_D4_A1: + 1 t_p5 - 1 t_p4 - 60 yd_D4_p5 - 60 ya_A1_p4 >= -60
 sep_AD_p5_q4_D4_A2: + 1 t_p5 - 1 t_p4 - 60 yd_D4_p5 - 60 ya_A2_p4 >= -60
 sep_AD_p5_q4_D4_A3: + 1 t_p5 - 1 t_p4 - 60 yd_D4_p5 - 60 ya_A3_p4 >= -60
 sep_DD_p5_q4_D4_D1: + 1 t_p5 - 1 t_p4 - 60 yd_D4_p5 - 60 yd_D1_p4 >= -60
 sep_AD_p5_q4_D4_A4: + 1 t_p5 - 1 t_p4 - 60 yd_D4_p5 - 60 ya_A4_p4 >= -60
 sep_DD_p5_q4_D4_D2: + 1 t_p5 - 1 t_p4 - 60 yd_D4_p5 - 60 yd_D2_p4 >= -60
 sep_DD_p5_q4_D4_D3: + 1 t_p5 - 1 t_p4 - 60 yd_D4_p5 - 60 yd_D3_p4 >= -60
 sep_AA_p5_q3_A2_A1: + 1 t_p5 - 1 t_p3 - 76 ya_A2_p5 - 76 ya_A1_p3 >= -76
 sep_AA_p5_q3_A2_A3: + 1 t_p5 - 1 t_p3 - 76 ya_A2_p5 - 76 ya_A3_p3 >= -76
 sep_DA_p5_q3_A2_D1: + 1 t_p5 - 1 t_p3 - 99 ya_A2_p5 - 99 yd_D1_p3 >= -99
 sep_AA_p5_q3_A2_A4: + 1 t_p5 - 1 t_p3 - 101 ya_A2_p5 - 101 ya_A4_p3 >= -101
 sep_DA_p5_q3_A2_D2: + 1 t_p5 - 1 t_p3 - 99 ya_A2_p5 - 99 yd_D2_p3 >= -99
 sep_AA_p5_q3_A3_A1: + 1 t_p5 - 1 t_p3 - 87 ya_A3_p5 - 87 ya_A1_p3 >= -87
 sep_AA_p5_q3_A3_A2: + 1 t_p5 - 1 t_p3 - 145 ya_A3_p5 - 145 ya_A2_p3 >= -145
 sep_DA_p5_q3_A3_D1: + 1 t_p5 - 1 t_p3 - 112 ya_A3_p5 - 112 yd_D1_p3 >= -112
 sep_AA_p5_q3_A3_A4: + 1 t_p5 - 1 t_p3 - 145 ya_A3_p5 - 145 ya_A4_p3 >= -145
 sep_DA_p5_q3_A3_D2: + 1 t_p5 - 1 t_p3 - 112 ya_A3_p5 - 112 yd_D2_p3 >= -112
 sep_AD_p5_q3_D1_A1: + 1 t_p5 - 1 t_p3 - 60 yd_D1_p5 - 60 ya_A1_p3 >= -60
 sep_AD_p5_q3_D1_A2: + 1 t_p5 - 1 t_p3 - 60 yd_D1_p5 - 60 ya_A2_p3 >= -60
 sep_AD_p5_q3_D1_A3: + 1 t_p5 - 1 t_p3 - 60 yd_D1_p5 - 60 ya_A3_p3 >= -60
 sep_AD_p5_q3_D1_A4: + 1 t_p5 - 1 t_p3 - 60 yd_D1_p5 - 60 ya_A4_p3 >= -60
 sep_DD_p5_q3_D1_D2: + 1 t_p5 - 1 t_p3 - 60 yd_D1_p5 - 60 yd_D2_p3 >= -60
 sep_AA_p5_q3_A4_A1: + 1 t_p5 - 1 t_p3 - 76 ya_A4_p5 - 76 ya_A1_p3 >= -76
 sep_AA_p5_q3_A4_A2: + 1 t_p5 - 1 t_p3 - 101 ya_A4_p5 - 101 ya_A2_p3 >= -101
 sep_AA_p5_q3_A4_A3: + 1 t_p5 - 1 t_p3 - 76 ya_A4_p5 - 76 ya_A3_p3 >= -76
 sep_DA_p5_q3_A4_D1: + 1 t_p5 - 1 t_p3 - 99 ya_A4_p5 - 99 yd_D1_p3 >= -99
 sep_DA_p5_q3_A4_D2: + 1 t_p5 - 1 t_p3 - 99 ya_A4_p5 - 99 yd_D2_p3 >= -99
 sep_AD_p5_q3_D2_A1: + 1 t_p5 - 1 t_p3 - 60 yd_D2_p5 - 60 ya_A1_p3 >= -60
 sep_AD_p5_q3_D2_A2: + 1 t_p5 - 1 t_p3 - 60 yd_D2_p5 - 60 ya_A2_p3 >= -60
 sep_AD_p5_q3_D2_A3: + 1 t_p5 - 1 t_p3 - 60 yd_D2_p5 - 60 ya_A3_p3 >= -60
 sep_DD_p5_q3_D2_D1: + 1 t_p5 - 1 t_p3 - 60 yd_D2_p5 - 60 yd_D1_p3 >= -60
 sep_AD_p5_q3_D2_A4: + 1 t_p5 - 1 t_p3 - 60 yd_D2_p5 - 60 ya_A4_p3 >= -60
 sep_AD_p5_q3_D3_A1: + 1 t_p5 - 1 t_p3 - 60 yd_D3_p5 - 60 ya_A1_p3 >= -60
 sep_AD_p5_q3_D3_A2: + 1 t_p5 - 1 t_p3 - 60 yd_D3_p5 - 60 ya_A2_p3 >= -60
 sep_AD_p5_q3_D3_A3: + 1 t_p5 - 1 t_p3 - 60 yd_D3_p5 - 60 ya_A3_p3 >= -60
 sep_DD_p5_q3_D3_D1: + 1 t_p5 - 1 t_p3 - 60 yd_D3_p5 - 60 yd_D1_p3 >= -60
 sep_AD_p5_q3_D3_A4: + 1 t_p5 - 1 t_p3 - 60 yd_D3_p5 - 60 ya_A4_p3 >= -60
 sep_DD_p5_q3_D3_D2: + 1 t_p5 - 1 t_p3 - 60 yd_D3_p5 - 60 yd_D2_p3 >= -60
 sep_AD_p5_q3_D4_A1: + 1 t_p5 - 1 t_p3 - 60 yd_D4_p5 - 60 ya_A1_p3 >= -60
 sep_AD_p5_q3_D4_A2: + 1 t_p5 - 1 t_p3 - 60 yd_D4_p5 - 60 ya_A2_p3 >= -60
 sep_AD_p5_q3_D4_A3: + 1 t_p5 - 1 t_p3 - 60 yd_D4_p5 - 60 ya_A3_p3 >= -60
 sep_DD_p5_q3_D4_D1: + 1 t_p5 - 1 t_p3 - 60 yd_D4_p5 - 60 yd_D1_p3 >= -60
 sep_AD_p5_q3_D4_A4: + 1 t_p5 - 1 t_p3 - 60 yd_D4_p5 - 60 ya_A4_p3 >= -60
 sep_DD_p5_q3_D4_D2: + 1 t_p5 - 1 t_p3 - 60 yd_D4_p5 - 60 yd_D2_p3 >= -60
 sep_AA_p5_q2_A2_A1: + 1 t_p5 - 1 t_p2 - 76 ya_A2_p5 - 76 ya_A1_p2 >= -76
 sep_AA_p5_q2_A2_A3: + 1 t_p5 - 1 t_p2 - 76 ya_A2_p5 - 76 ya_A3_p2 >= -76
 sep_DA_p5_q2_A2_D1: + 1 t_p5 - 1 t_p2 - 99 ya_A2_p5 - 99 yd_D1_p2 >= -99
 sep_AA_p5_q2_A2_A4: + 1 t_p5 - 1 t_p2 - 101 ya_A2_p5 - 101 ya_A4_p2 >= -101
 sep_AA_p5_q2_A3_A1: + 1 t_p5 - 1 t_p2 - 87 ya_A3_p5 - 87 ya_A1_p2 >= -87
 sep_AA_p5_q2_A3_A2: + 1 t_p5 - 1 t_p2 - 145 ya_A3_p5 - 145 ya_A2_p2 >= -145
 sep_DA_p5_q2_A3_D1: + 1 t_p5 - 1 t_p2 - 112 ya_A3_p5 - 112 yd_D1_p2 >= -112
 sep_AA_p5_q2_A3_A4: + 1 t_p5 - 1 t_p2 - 145 ya_A3_p5 - 145 ya_A4_p2 >= -145
 sep_AD_p5_q2_D1_A1: + 1 t_p5 - 1 t_p2 - 60 yd_D1_p5 - 60 ya_A1_p2 >= -60
 sep_AD_p5_q2_D1_A2: + 1 t_p5 - 1 t_p2 - 60 yd_D1_p5 - 60 ya_A2_p2 >= -60
 sep_AD_p5_q2_D1_A3: + 1 t_p5 - 1 t_p2 - 60 yd_D1_p5 - 60 ya_A3_p2 >= -60
 sep_AD_p5_q2_D1_A4: + 1 t_p5 - 1 t_p2 - 60 yd_D1_p5 - 60 ya_A4_p2 >= -60
 sep_AA_p5_q2_A4_A1: + 1 t_p5 - 1 t_p2 - 76 ya_A4_p5 - 76 ya_A1_p2 >= -76
 sep_AA_p5_q2_A4_A2: + 1 t_p5 - 1 t_p2 - 101 ya_A4_p5 - 101 ya_A2_p2 >= -101
 sep_AA_p5_q2_A4_A3: + 1 t_p5 - 1 t_p2 - 76 ya_A4_p5 - 76 ya_A3_p2 >= -76
 sep_DA_p5_q2_A4_D1: + 1 t_p5 - 1 t_p2 - 99 ya_A4_p5 - 99 yd_D1_p2 >= -99
 sep_AD_p5_q2_D2_A1: + 1 t_p5 - 1 t_p2 - 60 yd_D2_p5 - 60 ya_A1_p2 >= -60
 sep_AD_p5_q2_D2_A2: + 1 t_p5 - 1 t_p2 - 60 yd_D2_p5 - 60 ya_A2_p2 >= -60
 sep_AD_p5_q2_D2_A3: + 1 t_p5 - 1 t_p2 - 60 yd_D2_p5 - 60 ya_A3_p2 >= -60
 sep_DD_p5_q2_D2_D1: + 1 t_p5 - 1 t_p2 - 60 yd_D2_p5 - 60 yd_D1_p2 >= -60
 sep_AD_p5_q2_D2_A4: + 1 t_p5 - 1 t_p2 - 60 yd_D2_p5 - 60 ya_A4_p2 >= -60
 sep_AD_p5_q2_D3_A1: + 1 t_p5 - 1 t_p2 - 60 yd_D3_p5 - 60 ya_A1_p2 >= -60
 sep_AD_p5_q2_D3_A2: + 1 t_p5 - 1 t_p2 - 60 yd_D3_p5 - 60 ya_A2_p2 >= -60
 sep_AD_p5_q2_D3_A3: + 1 t_p5 - 1 t_p2 - 60 yd_D3_p5 - 60 ya_A3_p2 >= -60
 sep_DD_p5_q2_D3_D1: + 1 t_p5 - 1 t_p2 - 60 yd_D3_p5 - 60 yd_D1_p2 >= -60
 sep_AD_p5_q2_D3_A4: + 1 t_p5 - 1 t_p2 - 60 yd_D3_p5 - 60 ya_A4_p2 >= -60
 sep_AD_p5_q2_D4_A1: + 1 t_p5 - 1 t_p2 - 60 yd_D4_p5 - 60 ya_A1_p2 >= -60
 sep_AD_p5_q2_D4_A2: + 1 t_p5 - 1 t_p2 - 60 yd_D4_p5 - 60 ya_A2_p2 >= -60
 sep_AD_p5_q2_D4_A3: + 1 t_p5 - 1 t_p2 - 60 yd_D4_p5 - 60 ya_A3_p2 >= -60
 sep_DD_p5_q2_D4_D1: + 1 t_p5 - 1 t_p2 - 60 yd_D4_p5 - 60 yd_D1_p2 >= -60
 sep_AD_p5_q2_D4_A4: + 1 t_p5 - 1 t_p2 - 60 yd_D4_p5 - 60 ya_A4_p2 >= -60
 sep_AA_p5_q1_A2_A1: + 1 t_p5 - 1 t_p1 - 76 ya_A2_p5 - 76 ya_A1_p1 >= -76
 sep_AA_p5_q1_A2_A3: + 1 t_p5 - 1 t_p1 - 76 ya_A2_p5 - 76 ya_A3_p1 >= -76
 sep_DA_p5_q1_A2_D1: + 1 t_p5 - 1 t_p1 - 99 ya_A2_p5 - 99 yd_D1_p1 >= -99
 sep_AA_p5_q1_A3_A1: + 1 t_p5 - 1 t_p1 - 87 ya_A3_p5 - 87 ya_A1_p1 >= -87
 sep_AA_p5_q1_A3_A2: + 1 t_p5 - 1 t_p1 - 145 ya_A3_p5 - 145 ya_A2_p1 >= -145
 sep_DA_p5_q1_A3_D1: + 1 t_p5 - 1 t_p1 - 112 ya_A3_p5 - 112 yd_D1_p1 >= -112
 sep_AD_p5_q1_D1_A1: + 1 t_p5 - 1 t_p1 - 60 yd_D1_p5 - 60 ya_A1_p1 >= -60
 sep_AD_p5_q1_D1_A2: + 1 t_p5 - 1 t_p1 - 60 yd_D1_p5 - 60 ya_A2_p1 >= -60
 sep_AD_p5_q1_D1_A3: + 1 t_p5 - 1 t_p1 - 60 yd_D1_p5 - 60 ya_A3_p1 >= -60
 sep_AA_p5_q1_A4_A1: + 1 t_p5 - 1 t_p1 - 76 ya_A4_p5 - 76 ya_A1_p1 >= -76
 sep_AA_p5_q1_A4_A2: + 1 t_p5 - 1 t_p1 - 101 ya_A4_p5 - 101 ya_A2_p1 >= -101
 sep_AA_p5_q1_A4_A3: + 1 t_p5 - 1 t_p1 - 76 ya_A4_p5 - 76 ya_A3_p1 >= -76
 sep_DA_p5_q1_A4_D1: + 1 t_p5 - 1 t_p1 - 99 ya_A4_p5 - 99 yd_D1_p1 >= -99
 sep_AD_p5_q1_D2_A1: + 1 t_p5 - 1 t_p1 - 60 yd_D2_p5 - 60 ya_A1_p1 >= -60
 sep_AD_p5_q1_D2_A2: + 1 t_p5 - 1 t_p1 - 60 yd_D2_p5 - 60 ya_A2_p1 >= -60
 sep_AD_p5_q1_D2_A3: + 1 t_p5 - 1 t_p1 - 60 yd_D2_p5 - 60 ya_A3_p1 >= -60
 sep_DD_p5_q1_D2_D1: + 1 t_p5 - 1 t_p1 - 60 yd_D2_p5 - 60 yd_D1_p1 >= -60
 sep_AD_p5_q1_D3_A1: + 1 t_p5 - 1 t_p1 - 60 yd_D3_p5 - 60 ya_A1_p1 >= -60
 sep_AD_p5_q1_D3_A2: + 1 t_p5 - 1 t_p1 - 60 yd_D3_p5 - 60 ya_A2_p1 >= -60
 sep_AD_p5_q1_D3_A3: + 1 t_p5 - 1 t_p1 - 60 yd_D3_p5 - 60 ya_A3_p1 >= -60
 sep_DD_p5_q1_D3_D1: + 1 t_p5 - 1 t_p1 - 60 yd_D3_p5 - 60 yd_D1_p1 >= -60
 sep_AD_p5_q1_D4_A1: + 1 t_p5 - 1 t_p1 - 60 yd_D4_p5 - 60 ya_A1_p1 >= -60
 sep_AD_p5_q1_D4_A2: + 1 t_p5 - 1 t_p1 - 60 yd_D4_p5 - 60 ya_A2_p1 >= -60
 sep_AD_p5_q1_D4_A3: + 1 t_p5 - 1 t_p1 - 60 yd_D4_p5 - 60 ya_A3_p1 >= -60
 sep_DD_p5_q1_D4_D1: + 1 t_p5 - 1 t_p1 - 60 yd_D4_p5 - 60 yd_D1_p1 >= -60
 sep_AA_p6_q5_A3_A2: + 1 t_p6 - 1 t_p5 - 145 ya_A3_p6 - 145 ya_A2_p5 >= -145
 sep_DA_p6_q5_A3_D1: + 1 t_p6 - 1 t_p5 - 112 ya_A3_p6 - 112 yd_D1_p5 >= -112
 sep_AA_p6_q5_A3_A4: + 1 t_p6 - 1 t_p5 - 145 ya_A3_p6 - 145 ya_A4_p5 >= -145
 sep_DA_p6_q5_A3_D2: + 1 t_p6 - 1 t_p5 - 112 ya_A3_p6 - 112 yd_D2_p5 >= -112
 sep_DA_p6_q5_A3_D3: + 1 t_p6 - 1 t_p5 - 112 ya_A3_p6 - 112 yd_D3_p5 >= -112
 sep_DA_p6_q5_A3_D4: + 1 t_p6 - 1 t_p5 - 112 ya_A3_p6 - 112 yd_D4_p5 >= -112
 sep_AD_p6_q5_D1_A2: + 1 t_p6 - 1 t_p5 - 60 yd_D1_p6 - 60 ya_A2_p5 >= -60
 sep_AD_p6_q5_D1_A3: + 1 t_p6 - 1 t_p5 - 60 yd_D1_p6 - 60 ya_A3_p5 >= -60
 sep_AD_p6_q5_D1_A4: + 1 t_p6 - 1 t_p5 - 60 yd_D1_p6 - 60 ya_A4_p5 >= -60
 sep_DD_p6_q5_D1_D2: + 1 t_p6 - 1 t_p5 - 60 yd_D1_p6 - 60 yd_D2_p5 >= -60
 sep_DD_p6_q5_D1_D3: + 1 t_p6 - 1 t_p5 - 60 yd_D1_p6 - 60 yd_D3_p5 >= -60
 sep_DD_p6_q5_D1_D4: + 1 t_p6 - 1 t_p5 - 60 yd_D1_p6 - 60 yd_D4_p5 >= -60
 sep_AA_p6_q5_A4_A2: + 1 t_p6 - 1 t_p5 - 101 ya_A4_p6 - 101 ya_A2_p5 >= -101
 sep_AA_p6_q5_A4_A3: + 1 t_p6 - 1 t_p5 - 76 ya_A4_p6 - 76 ya_A3_p5 >= -76
 sep_DA_p6_q5_A4_D1: + 1 t_p6 - 1 t_p5 - 99 ya_A4_p6 - 99 yd_D1_p5 >= -99
 sep_DA_p6_q5_A4_D2: + 1 t_p6 - 1 t_p5 - 99 ya_A4_p6 - 99 yd_D2_p5 >= -99
 sep_DA_p6_q5_A4_D3: + 1 t_p6 - 1 t_p5 - 99 ya_A4_p6 - 99 yd_D3_p5 >= -99
 sep_DA_p6_q5_A4_D4: + 1 t_p6 - 1 t_p5 - 99 ya_A4_p6 - 99 yd_D4_p5 >= -99
 sep_AD_p6_q5_D2_A2: + 1 t_p6 - 1 t_p5 - 60 yd_D2_p6 - 60 ya_A2_p5 >= -60
 sep_AD_p6_q5_D2_A3: + 1 t_p6 - 1 t_p5 - 60 yd_D2_p6 - 60 ya_A3_p5 >= -60
 sep_DD_p6_q5_D2_D1: + 1 t_p6 - 1 t_p5 - 60 yd_D2_p6 - 60 yd_D1_p5 >= -60
 sep_AD_p6_q5_D2_A4: + 1 t_p6 - 1 t_p5 - 60 yd_D2_p6 - 60 ya_A4_p5 >= -60
 sep_DD_p6_q5_D2_D3: + 1 t_p6 - 1 t_p5 - 60 yd_D2_p6 - 60 yd_D3_p5 >= -60
 sep_DD_p6_q5_D2_D4: + 1 t_p6 - 1 t_p5 - 60 yd_D2_p6 - 60 yd_D4_p5 >= -60
 sep_AD_p6_q5_D3_A2: + 1 t_p6 - 1 t_p5 - 60 yd_D3_p6 - 60 ya_A2_p5 >= -60
 sep_AD_p6_q5_D3_A3: + 1 t_p6 - 1 t_p5 - 60 yd_D3_p6 - 60 ya_A3_p5 >= -60
 sep_DD_p6_q5_D3_D1: + 1 t_p6 - 1 t_p5 - 60 yd_D3_p6 - 60 yd_D1_p5 >= -60
 sep_AD_p6_q5_D3_A4: + 1 t_p6 - 1 t_p5 - 60 yd_D3_p6 - 60 ya_A4_p5 >= -60
 sep_DD_p6_q5_D3_D2: + 1 t_p6 - 1 t_p5 - 60 yd_D3_p6 - 60 yd_D2_p5 >= -60
 sep_DD_p6_q5_D3_D4: + 1 t_p6 - 1 t_p5 - 60 yd_D3_p6 - 60 yd_D4_p5 >= -60
 sep_AD_p6_q5_D4_A2: + 1 t_p6 - 1 t_p5 - 60 yd_D4_p6 - 60 ya_A2_p5 >= -60
 sep_AD_p6_q5_D4_A3: + 1 t_p6 - 1 t_p5 - 60 yd_D4_p6 - 60 ya_A3_p5 >= -60
 sep_DD_p6_q5_D4_D1: + 1 t_p6 - 1 t_p5 - 60 yd_D4_p6 - 60 yd_D1_p5 >= -60
 sep_AD_p6_q5_D4_A4: + 1 t_p6 - 1 t_p5 - 60 yd_D4_p6 - 60 ya_A4_p5 >= -60
 sep_DD_p6_q5_D4_D2: + 1 t_p6 - 1 t_p5 - 60 yd_D4_p6 - 60 yd_D2_p5 >= -60
 sep_DD_p6_q5_D4_D3: + 1 t_p6 - 1 t_p5 - 60 yd_D4_p6 - 60 yd_D3_p5 >= -60
 sep_AA_p6_q4_A3_A1: + 1 t_p6 - 1 t_p4 - 87 ya_A3_p6 - 87 ya_A1_p4 >= -87
 sep_AA_p6_q4_A3_A2: + 1 t_p6 - 1 t_p4 - 145 ya_A3_p6 - 145 ya_A2_p4 >= -145
 sep_DA_p6_q4_A3_D1: + 1 t_p6 - 1 t_p4 - 112 ya_A3_p6 - 112 yd_D1_p4 >= -112
 sep_AA_p6_q4_A3_A4: + 1 t_p6 - 1 t_p4 - 145 ya_A3_p6 - 145 ya_A4_p4 >= -145
 sep_DA_p6_q4_A3_D2: + 1 t_p6 - 1 t_p4 - 112 ya_A3_p6 - 112 yd_D2_p4 >= -112
 sep_DA_p6_q4_A3_D3: + 1 t_p6 - 1 t_p4 - 112 ya_A3_p6 - 112 yd_D3_p4 >= -112
 sep_AD_p6_q4_D1_A1: + 1 t_p6 - 1 t_p4 - 60 yd_D1_p6 - 60 ya_A1_p4 >= -60
 sep_AD_p6_q4_D1_A2: + 1 t_p6 - 1 t_p4 - 60 yd_D1_p6 - 60 ya_A2_p4 >= -60
 sep_AD_p6_q4_D1_A3: + 1 t_p6 - 1 t_p4 - 60 yd_D1_p6 - 60 ya_A3_p4 >= -60
 sep_AD_p6_q4_D1_A4: + 1 t_p6 - 1 t_p4 - 60 yd_D1_p6 - 60 ya_A4_p4 >= -60
 sep_DD_p6_q4_D1_D2: + 1 t_p6 - 1 t_p4 - 60 yd_D1_p6 - 60 yd_D2_p4 >= -60
 sep_DD_p6_q4_D1_D3: + 1 t_p6 - 1 t_p4 - 60 yd_D1_p6 - 60 yd_D3_p4 >= -60
 sep_AA_p6_q4_A4_A1: + 1 t_p6 - 1 t_p4 - 76 ya_A4_p6 - 76 ya_A1_p4 >= -76
 sep_AA_p6_q4_A4_A2: + 1 t_p6 - 1 t_p4 - 101 ya_A4_p6 - 101 ya_A2_p4 >= -101
 sep_AA_p6_q4_A4_A3: + 1 t_p6 - 1 t_p4 - 76 ya_A4_p6 - 76 ya_A3_p4 >= -76
 sep_DA_p6_q4_A4_D1: + 1 t_p6 - 1 t_p4 - 99 ya_A4_p6 - 99 yd_D1_p4 >= -99
 sep_DA_p6_q4_A4_D2: + 1 t_p6 - 1 t_p4 - 99 ya_A4_p6 - 99 yd_D2_p4 >= -99
 sep_DA_p6_q4_A4_D3: + 1 t_p6 - 1 t_p4 - 99 ya_A4_p6 - 99 yd_D3_p4 >= -99
 sep_AD_p6_q4_D2_A1: + 1 t_p6 - 1 t_p4 - 60 yd_D2_p6 - 60 ya_A1_p4 >= -60
 sep_AD_p6_q4_D2_A2: + 1 t_p6 - 1 t_p4 - 60 yd_D2_p6 - 60 ya_A2_p4 >= -60
 sep_AD_p6_q4_D2_A3: + 1 t_p6 - 1 t_p4 - 60 yd_D2_p6 - 60 ya_A3_p4 >= -60
 sep_DD_p6_q4_D2_D1: + 1 t_p6 - 1 t_p4 - 60 yd_D2_p6 - 60 yd_D1_p4 >= -60
 sep_AD_p6_q4_D2_A4: + 1 t_p6 - 1 t_p4 - 60 yd_D2_p6 - 60 ya_A4_p4 >= -60
 sep_DD_p6_q4_D2_D3: + 1 t_p6 - 1 t_p4 - 60 yd_D2_p6 - 60 yd_D3_p4 >= -60
 sep_AD_p6_q4_D3_A1: + 1 t_p6 - 1 t_p4 - 60 yd_D3_p6 - 60 ya_A1_p4 >= -60
 sep_AD_p6_q4_D3_A2: + 1 t_p6 - 1 t_p4 - 60 yd_D3_p6 - 60 ya_A2_p4 >= -60
 sep_AD_p6_q4_D3_A3: + 1 t_p6 - 1 t_p4 - 60 yd_D3_p6 - 60 ya_A3_p4 >= -60
 sep_DD_p6_q4_D3_D1: + 1 t_p6 - 1 t_p4 - 60 yd_D3_p6 - 60 yd_D1_p4 >= -60
 sep_AD_p6_q4_D3_A4: + 1 t_p6 - 1 t_p4 - 60 yd_D3_p6 - 60 ya_A4_p4 >= -60
 sep_DD_p6_q4_D3_D2: + 1 t_p6 - 1 t_p4 - 60 yd_D3_p6 - 60 yd_D2_p4 >= -60
 sep_AD_p6_q4_D4_A1: + 1 t_p6 - 1 t_p4 - 60 yd_D4_p6 - 60 ya_A1_p4 >= -60
 sep_AD_p6_q4_D4_A2: + 1 t_p6 - 1 t_p4 - 60 yd_D4_p6 - 60 ya_A2_p4 >= -60
 sep_AD_p6_q4_D4_A3: + 1 t_p6 - 1 t_p4 - 60 yd_D4_p6 - 60 ya_A3_p4 >= -60
 sep_DD_p6_q4_D4_D1: + 1 t_p6 - 1 t_p4 - 60 yd_D4_p6 - 60 yd_D1_p4 >= -60
 sep_AD_p6_q4_D4_A4: + 1 t_p6 - 1 t_p4 - 60 yd_D4_p6 - 60 ya_A4_p4 >= -60
 sep_DD_p6_q4_D4_D2: + 1 t_p6 - 1 t_p4 - 60 yd_D4_p6 - 60 yd_D2_p4 >= -60
 sep_DD_p6_q4_D4_D3: + 1 t_p6 - 1 t_p4 - 60 yd_D4_p6 - 60 yd_D3_p4 >= -60
 sep_AA_p6_q3_A3_A1: + 1 t_p6 - 1 t_p3 - 87 ya_A3_p6 - 87 ya_A1_p3 >= -87
 sep_AA_p6_q3_A3_A2: + 1 t_p6 - 1 t_p3 - 145 ya_A3_p6 - 145 ya_A2_p3 >= -145
 sep_DA_p6_q3_A3_D1: + 1 t_p6 - 1 t_p3 - 112 ya_A3_p6 - 112 yd_D1_p3 >= -112
 sep_AA_p6_q3_A3_A4: + 1 t_p6 - 1 t_p3 - 145 ya_A3_p6 - 145 ya_A4_p3 >= -145
 sep_DA_p6_q3_A3_D2: + 1 t_p6 - 1 t_p3 - 112 ya_A3_p6 - 112 yd_D2_p3 >= -112
 sep_AD_p6_q3_D1_A1: + 1 t_p6 - 1 t_p3 - 60 yd_D1_p6 - 60 ya_A1_p3 >= -60
 sep_AD_p6_q3_D1_A2: + 1 t_p6 - 1 t_p3 - 60 yd_D1_p6 - 60 ya_A2_p3 >= -60
 sep_AD_p6_q3_D1_A3: + 1 t_p6 - 1 t_p3 - 60 yd_D1_p6 - 60 ya_A3_p3 >= -60
 sep_AD_p6_q3_D1_A4: + 1 t_p6 - 1 t_p3 - 60 yd_D1_p6 - 60 ya_A4_p3 >= -60
 sep_DD_p6_q3_D1_D2: + 1 t_p6 - 1 t_p3 - 60 yd_D1_p6 - 60 yd_D2_p3 >= -60
 sep_AA_p6_q3_A4_A1: + 1 t_p6 - 1 t_p3 - 76 ya_A4_p6 - 76 ya_A1_p3 >= -76
 sep_AA_p6_q3_A4_A2: + 1 t_p6 - 1 t_p3 - 101 ya_A4_p6 - 101 ya_A2_p3 >= -101
 sep_AA_p6_q3_A4_A3: + 1 t_p6 - 1 t_p3 - 76 ya_A4_p6 - 76 ya_A3_p3 >= -76
 sep_DA_p6_q3_A4_D1: + 1 t_p6 - 1 t_p3 - 99 ya_A4_p6 - 99 yd_D1_p3 >= -99
 sep_DA_p6_q3_A4_D2: + 1 t_p6 - 1 t_p3 - 99 ya_A4_p6 - 99 yd_D2_p3 >= -99
 sep_AD_p6_q3_D2_A1: + 1 t_p6 - 1 t_p3 - 60 yd_D2_p6 - 60 ya_A1_p3 >= -60
 sep_AD_p6_q3_D2_A2: + 1 t_p6 - 1 t_p3 - 60 yd_D2_p6 - 60 ya_A2_p3 >= -60
 sep_AD_p6_q3_D2_A3: + 1 t_p6 - 1 t_p3 - 60 yd_D2_p6 - 60 ya_A3_p3 >= -60
 sep_DD_p6_q3_D2_D1: + 1 t_p6 - 1 t_p3 - 60 yd_D2_p6 - 60 yd_D1_p3 >= -60
 sep_AD_p6_q3_D2_A4: + 1 t_p6 - 1 t_p3 - 60 yd_D2_p6 - 60 ya_A4_p3 >= -60
 sep_AD_p6_q3_D3_A1: + 1 t_p6 - 1 t_p3 - 60 yd_D3_p6 - 60 ya_A1_p3 >= -60
 sep_AD_p6_q3_D3_A2: + 1 t_p6 - 1 t_p3 - 60 yd_D3_p6 - 60 ya_A2_p3 >= -60
 sep_AD_p6_q3_D3_A3: + 1 t_p6 - 1 t_p3 - 60 yd_D3_p6 - 60 ya_A3_p3 >= -60
 sep_DD_p6_q3_D3_D1: + 1 t_p6 - 1 t_p3 - 60 yd_D3_p6 - 60 yd_D1_p3 >= -60
 sep_AD_p6_q3_D3_A4: + 1 t_p6 - 1 t_p3 - 60 yd_D3_p6 - 60 ya_A4_p3 >= -60
 sep_DD_p6_q3_D3_D2: + 1 t_p6 - 1 t_p3 - 60 yd_D3_p6 - 60 yd_D2_p3 >= -60
 sep_AD_p6_q3_D4_A1: + 1 t_p6 - 1 t_p3 - 60 yd_D4_p6 - 60 ya_A1_p3 >= -60
 sep_AD_p6_q3_D4_A2: + 1 t_p6 - 1 t_p3 - 60 yd_D4_p6 - 60 ya_A2_p3 >= -60
 sep_AD_p6_q3_D4_A3: + 1 t_p6 - 1 t_p3 - 60 yd_D4_p6 - 60 ya_A3_p3 >= -60
 sep_DD_p6_q3_D4_D1: + 1 t_p6 - 1 t_p3 - 60 yd_D4_p6 - 60 yd_D1_p3 >= -60
 sep_AD_p6_q3_D4_A4: + 1 t_p6 - 1 t_p3 - 60 yd_D4_p6 - 60 ya_A4_p3 >= -60
 sep_DD_p6_q3_D4_D2: + 1 t_p6 - 1 t_p3 - 60 yd_D4_p6 - 60 yd_D2_p3 >= -60
 sep_AA_p6_q2_A3_A1: + 1 t_p6 - 1 t_p2 - 87 ya_A3_p6 - 87 ya_A1_p2 >= -87
 sep_AA_p6_q2_A3_A2: + 1 t_p6 - 1 t_p2 - 145 ya_A3_p6 - 145 ya_A2_p2 >= -145
 sep_DA_p6_q2_A3_D1: + 1 t_p6 - 1 t_p2 - 112 ya_A3_p6 - 112 yd_D1_p2 >= -112
 sep_AA_p6_q2_A3_A4: + 1 t_p6 - 1 t_p2 - 145 ya_A3_p6 - 145 ya_A4_p2 >= -145
 sep_AD_p6_q2_D1_A1: + 1 t_p6 - 1 t_p2 - 60 yd_D1_p6 - 60 ya_A1_p2 >= -60
 sep_AD_p6_q2_D1_A2: + 1 t_p6 - 1 t_p2 - 60 yd_D1_p6 - 60 ya_A2_p2 >= -60
 sep_AD_p6_q2_D1_A3: + 1 t_p6 - 1 t_p2 - 60 yd_D1_p6 - 60 ya_A3_p2 >= -60
 sep_AD_p6_q2_D1_A4: + 1 t_p6 - 1 t_p2 - 60 yd_D1_p6 - 60 ya_A4_p2 >= -60
 sep_AA_p6_q2_A4_A1: + 1 t_p6 - 1 t_p2 - 76 ya_A4_p6 - 76 ya_A1_p2 >= -76
 sep_AA_p6_q2_A4_A2: + 1 t_p6 - 1 t_p2 - 101 ya_A4_p6 - 101 ya_A2_p2 >= -101
 sep_AA_p6_q2_A4_A3: + 1 t_p6 - 1 t_p2 - 76 ya_A4_p6 - 76 ya_A3_p2 >= -76
 sep_DA_p6_q2_A4_D1: + 1 t_p6 - 1 t_p2 - 99 ya_A4_p6 - 99 yd_D1_p2 >= -99
 sep_AD_p6_q2_D2_A1: + 1 t_p6 - 1 t_p2 - 60 yd_D2_p6 - 60 ya_A1_p2 >= -60
 sep_AD_p6_q2_D2_A2: + 1 t_p6 - 1 t_p2 - 60 yd_D2_p6 - 60 ya_A2_p2 >= -60
 sep_AD_p6_q2_D2_A3: + 1 t_p6 - 1 t_p2 - 60 yd_D2_p6 - 60 ya_A3_p2 >= -60
 sep_DD_p6_q2_D2_D1: + 1 t_p6 - 1 t_p2 - 60 yd_D2_p6 - 60 yd_D1_p2 >= -60
 sep_AD_p6_q2_D2_A4: + 1 t_p6 - 1 t_p2 - 60 yd_D2_p6 - 60 ya_A4_p2 >= -60
 sep_AD_p6_q2_D3_A1: + 1 t_p6 - 1 t_p2 - 60 yd_D3_p6 - 60 ya_A1_p2 >= -60
 sep_AD_p6_q2_D3_A2: + 1 t_p6 - 1 t_p2 - 60 yd_D3_p6 - 60 ya_A2_p2 >= -60
 sep_AD_p6_q2_D3_A3: + 1 t_p6 - 1 t_p2 - 60 yd_D3_p6 - 60 ya_A3_p2 >= -60
 sep_DD_p6_q2_D3_D1: + 1 t_p6 - 1 t_p2 - 60 yd_D3_p6 - 60 yd_D1_p2 >= -60
 sep_AD_p6_q2_D3_A4: + 1 t_p6 - 1 t_p2 - 60 yd_D3_p6 - 60 ya_A4_p2 >= -60
 sep_AD_p6_q2_D4_A1: + 1 t_p6 - 1 t_p2 - 60 yd_D4_p6 - 60 ya_A1_p2 >= -60
 sep_AD_p6_q2_D4_A2: + 1 t_p6 - 1 t_p2 - 60 yd_D4_p6 - 60 ya_A2_p2 >= -60
 sep_AD_p6_q2_D4_A3: + 1 t_p6 - 1 t_p2 - 60 yd_D4_p6 - 60 ya_A3_p2 >= -60
 sep_DD_p6_q2_D4_D1: + 1 t_p6 - 1 t_p2 - 60 yd_D4_p6 - 60 yd_D1_p2 >= -60
 sep_AD_p6_q2_D4_A4: + 1 t_p6 - 1 t_p2 - 60 yd_D4_p6 - 60 ya_A4_p2 >= -60
 sep_AA_p6_q1_A3_A1: + 1 t_p6 - 1 t_p1 - 87 ya_A3_p6 - 87 ya_A1_p1 >= -87
 sep_AA_p6_q1_A3_A2: + 1 t_p6 - 1 t_p1 - 145 ya_A3_p6 - 145 ya_A2_p1 >= -145
 sep_DA_p6_q1_A3_D1: + 1 t_p6 - 1 t_p1 - 112 ya_A3_p6 - 112 yd_D1_p1 >= -112
 sep_AD_p6_q1_D1_A1: + 1 t_p6 - 1 t_p1 - 60 yd_D1_p6 - 60 ya_A1_p1 >= -60
 sep_AD_p6_q1_D1_A2: + 1 t_p6 - 1 t_p1 - 60 yd_D1_p6 - 60 ya_A2_p1 >= -60
 sep_AD_p6_q1_D1_A3: + 1 t_p6 - 1 t_p1 - 60 yd_D1_p6 - 60 ya_A3_p1 >= -60
 sep_AA_p6_q1_A4_A1: + 1 t_p6 - 1 t_p1 - 76 ya_A4_p6 - 76 ya_A1_p1 >= -76
 sep_AA_p6_q1_A4_A2: + 1 t_p6 - 1 t_p1 - 101 ya_A4_p6 - 101 ya_A2_p1 >= -101
 sep_AA_p6_q1_A4_A3: + 1 t_p6 - 1 t_p1 - 76 ya_A4_p6 - 76 ya_A3_p1 >= -76
 sep_DA_p6_q1_A4_D1: + 1 t_p6 - 1 t_p1 - 99 ya_A4_p6 - 99 yd_D1_p1 >= -99
 sep_AD_p6_q1_D2_A1: + 1 t_p6 - 1 t_p1 - 60 yd_D2_p6 - 60 ya_A1_p1 >= -60
 sep_AD_p6_q1_D2_A2: + 1 t_p6 - 1 t_p1 - 60 yd_D2_p6 - 60 ya_A2_p1 >= -60
 sep_AD_p6_q1_D2_A3: + 1 t_p6 - 1 t_p1 - 60 yd_D2_p6 - 60 ya_A3_p1 >= -60
 sep_DD_p6_q1_D2_D1: + 1 t_p6 - 1 t_p1 - 60 yd_D2_p6 - 60 yd_D1_p1 >= -60
 sep_AD_p6_q1_D3_A1: + 1 t_p6 - 1 t_p1 - 60 yd_D3_p6 - 60 ya_A1_p1 >= -60
 sep_AD_p6_q1_D3_A2: + 1 t_p6 - 1 t_p1 - 60 yd_D3_p6 - 60 ya_A2_p1 >= -60
 sep_AD_p6_q1_D3_A3: + 1 t_p6 - 1 t_p1 - 60 yd_D3_p6 - 60 ya_A3_p1 >= -60
 sep_DD_p6_q1_D3_D1: + 1 t_p6 - 1 t_p1 - 60 yd_D3_p6 - 60 yd_D1_p1 >= -60
 sep_AD_p6_q1_D4_A1: + 1 t_p6 - 1 t_p1 - 60 yd_D4_p6 - 60 ya_A1_p1 >= -60
 sep_AD_p6_q1_D4_A2: + 1 t_p6 - 1 t_p1 - 60 yd_D4_p6 - 60 ya_A2_p1 >= -60
 sep_AD_p6_q1_D4_A3: + 1 t_p6 - 1 t_p1 - 60 yd_D4_p6 - 60 ya_A3_p1 >= -60
 sep_DD_p6_q1_D4_D1: + 1 t_p6 - 1 t_p1 - 60 yd_D4_p6 - 60 yd_D1_p1 >= -60
 sep_AD_p7_q6_D1_A3: + 1 t_p7 - 1 t_p6 - 60 yd_D1_p7 - 60 ya_A3_p6 >= -60
 sep_AD_p7_q6_D1_A4: + 1 t_p7 - 1 t_p6 - 60 yd_D1_p7 - 60 ya_A4_p6 >= -60
 sep_DD_p7_q6_D1_D2: + 1 t_p7 - 1 t_p6 - 60 yd_D1_p7 - 60 yd_D2_p6 >= -60
 sep_DD_p7_q6_D1_D3: + 1 t_p7 - 1 t_p6 - 60 yd_D1_p7 - 60 yd_D3_p6 >= -60
 sep_DD_p7_q6_D1_D4: + 1 t_p7 - 1 t_p6 - 60 yd_D1_p7 - 60 yd_D4_p6 >= -60
 sep_AA_p7_q6_A4_A3: + 1 t_p7 - 1 t_p6 - 76 ya_A4_p7 - 76 ya_A3_p6 >= -76
 sep_DA_p7_q6_A4_D1: + 1 t_p7 - 1 t_p6 - 99 ya_A4_p7 - 99 yd_D1_p6 >= -99
 sep_DA_p7_q6_A4_D2: + 1 t_p7 - 1 t_p6 - 99 ya_A4_p7 - 99 yd_D2_p6 >= -99
 sep_DA_p7_q6_A4_D3: + 1 t_p7 - 1 t_p6 - 99 ya_A4_p7 - 99 yd_D3_p6 >= -99
 sep_DA_p7_q6_A4_D4: + 1 t_p7 - 1 t_p6 - 99 ya_A4_p7 - 99 yd_D4_p6 >= -99
 sep_AD_p7_q6_D2_A3: + 1 t_p7 - 1 t_p6 - 60 yd_D2_p7 - 60 ya_A3_p6 >= -60
 sep_DD_p7_q6_D2_D1: + 1 t_p7 - 1 t_p6 - 60 yd_D2_p7 - 60 yd_D1_p6 >= -60
 sep_AD_p7_q6_D2_A4: + 1 t_p7 - 1 t_p6 - 60 yd_D2_p7 - 60 ya_A4_p6 >= -60
 sep_DD_p7_q6_D2_D3: + 1 t_p7 - 1 t_p6 - 60 yd_D2_p7 - 60 yd_D3_p6 >= -60
 sep_DD_p7_q6_D2_D4: + 1 t_p7 - 1 t_p6 - 60 yd_D2_p7 - 60 yd_D4_p6 >= -60
 sep_AD_p7_q6_D3_A3: + 1 t_p7 - 1 t_p6 - 60 yd_D3_p7 - 60 ya_A3_p6 >= -60
 sep_DD_p7_q6_D3_D1: + 1 t_p7 - 1 t_p6 - 60 yd_D3_p7 - 60 yd_D1_p6 >= -60
 sep_AD_p7_q6_D3_A4: + 1 t_p7 - 1 t_p6 - 60 yd_D3_p7 - 60 ya_A4_p6 >= -60
 sep_DD_p7_q6_D3_D2: + 1 t_p7 - 1 t_p6 - 60 yd_D3_p7 - 60 yd_D2_p6 >= -60
 sep_DD_p7_q6_D3_D4: + 1 t_p7 - 1 t_p6 - 60 yd_D3_p7 - 60 yd_D4_p6 >= -60
 sep_AD_p7_q6_D4_A3: + 1 t_p7 - 1 t_p6 - 60 yd_D4_p7 - 60 ya_A3_p6 >= -60
 sep_DD_p7_q6_D4_D1: + 1 t_p7 - 1 t_p6 - 60 yd_D4_p7 - 60 yd_D1_p6 >= -60
 sep_AD_p7_q6_D4_A4: + 1 t_p7 - 1 t_p6 - 60 yd_D4_p7 - 60 ya_A4_p6 >= -60
 sep_DD_p7_q6_D4_D2: + 1 t_p7 - 1 t_p6 - 60 yd_D4_p7 - 60 yd_D2_p6 >= -60
 sep_DD_p7_q6_D4_D3: + 1 t_p7 - 1 t_p6 - 60 yd_D4_p7 - 60 yd_D3_p6 >= -60
 sep_AD_p7_q5_D1_A2: + 1 t_p7 - 1 t_p5 - 60 yd_D1_p7 - 60 ya_A2_p5 >= -60
 sep_AD_p7_q5_D1_A3: + 1 t_p7 - 1 t_p5 - 60 yd_D1_p7 - 60 ya_A3_p5 >= -60
 sep_AD_p7_q5_D1_A4: + 1 t_p7 - 1 t_p5 - 60 yd_D1_p7 - 60 ya_A4_p5 >= -60
 sep_DD_p7_q5_D1_D2: + 1 t_p7 - 1 t_p5 - 60 yd_D1_p7 - 60 yd_D2_p5 >= -60
 sep_DD_p7_q5_D1_D3: + 1 t_p7 - 1 t_p5 - 60 yd_D1_p7 - 60 yd_D3_p5 >= -60
 sep_DD_p7_q5_D1_D4: + 1 t_p7 - 1 t_p5 - 60 yd_D1_p7 - 60 yd_D4_p5 >= -60
 sep_AA_p7_q5_A4_A2: + 1 t_p7 - 1 t_p5 - 101 ya_A4_p7 - 101 ya_A2_p5 >= -101
 sep_AA_p7_q5_A4_A3: + 1 t_p7 - 1 t_p5 - 76 ya_A4_p7 - 76 ya_A3_p5 >= -76
 sep_DA_p7_q5_A4_D1: + 1 t_p7 - 1 t_p5 - 99 ya_A4_p7 - 99 yd_D1_p5 >= -99
 sep_DA_p7_q5_A4_D2: + 1 t_p7 - 1 t_p5 - 99 ya_A4_p7 - 99 yd_D2_p5 >= -99
 sep_DA_p7_q5_A4_D3: + 1 t_p7 - 1 t_p5 - 99 ya_A4_p7 - 99 yd_D3_p5 >= -99
 sep_DA_p7_q5_A4_D4: + 1 t_p7 - 1 t_p5 - 99 ya_A4_p7 - 99 yd_D4_p5 >= -99
 sep_AD_p7_q5_D2_A2: + 1 t_p7 - 1 t_p5 - 60 yd_D2_p7 - 60 ya_A2_p5 >= -60
 sep_AD_p7_q5_D2_A3: + 1 t_p7 - 1 t_p5 - 60 yd_D2_p7 - 60 ya_A3_p5 >= -60
 sep_DD_p7_q5_D2_D1: + 1 t_p7 - 1 t_p5 - 60 yd_D2_p7 - 60 yd_D1_p5 >= -60
 sep_AD_p7_q5_D2_A4: + 1 t_p7 - 1 t_p5 - 60 yd_D2_p7 - 60 ya_A4_p5 >= -60
 sep_DD_p7_q5_D2_D3: + 1 t_p7 - 1 t_p5 - 60 yd_D2_p7 - 60 yd_D3_p5 >= -60
 sep_DD_p7_q5_D2_D4: + 1 t_p7 - 1 t_p5 - 60 yd_D2_p7 - 60 yd_D4_p5 >= -60
 sep_AD_p7_q5_D3_A2: + 1 t_p7 - 1 t_p5 - 60 yd_D3_p7 - 60 ya_A2_p5 >= -60
 sep_AD_p7_q5_D3_A3: + 1 t_p7 - 1 t_p5 - 60 yd_D3_p7 - 60 ya_A3_p5 >= -60
 sep_DD_p7_q5_D3_D1: + 1 t_p7 - 1 t_p5 - 60 yd_D3_p7 - 60 yd_D1_p5 >= -60
 sep_AD_p7_q5_D3_A4: + 1 t_p7 - 1 t_p5 - 60 yd_D3_p7 - 60 ya_A4_p5 >= -60
 sep_DD_p7_q5_D3_D2: + 1 t_p7 - 1 t_p5 - 60 yd_D3_p7 - 60 yd_D2_p5 >= -60
 sep_DD_p7_q5_D3_D4: + 1 t_p7 - 1 t_p5 - 60 yd_D3_p7 - 60 yd_D4_p5 >= -60
 sep_AD_p7_q5_D4_A2: + 1 t_p7 - 1 t_p5 - 60 yd_D4_p7 - 60 ya_A2_p5 >= -60
 sep_AD_p7_q5_D4_A3: + 1 t_p7 - 1 t_p5 - 60 yd_D4_p7 - 60 ya_A3_p5 >= -60
 sep_DD_p7_q5_D4_D1: + 1 t_p7 - 1 t_p5 - 60 yd_D4_p7 - 60 yd_D1_p5 >= -60
 sep_AD_p7_q5_D4_A4: + 1 t_p7 - 1 t_p5 - 60 yd_D4_p7 - 60 ya_A4_p5 >= -60
 sep_DD_p7_q5_D4_D2: + 1 t_p7 - 1 t_p5 - 60 yd_D4_p7 - 60 yd_D2_p5 >= -60
 sep_DD_p7_q5_D4_D3: + 1 t_p7 - 1 t_p5 - 60 yd_D4_p7 - 60 yd_D3_p5 >= -60
 sep_AD_p7_q4_D1_A1: + 1 t_p7 - 1 t_p4 - 60 yd_D1_p7 - 60 ya_A1_p4 >= -60
 sep_AD_p7_q4_D1_A2: + 1 t_p7 - 1 t_p4 - 60 yd_D1_p7 - 60 ya_A2_p4 >= -60
 sep_AD_p7_q4_D1_A3: + 1 t_p7 - 1 t_p4 - 60 yd_D1_p7 - 60 ya_A3_p4 >= -60
 sep_AD_p7_q4_D1_A4: + 1 t_p7 - 1 t_p4 - 60 yd_D1_p7 - 60 ya_A4_p4 >= -60
 sep_DD_p7_q4_D1_D2: + 1 t_p7 - 1 t_p4 - 60 yd_D1_p7 - 60 yd_D2_p4 >= -60
 sep_DD_p7_q4_D1_D3: + 1 t_p7 - 1 t_p4 - 60 yd_D1_p7 - 60 yd_D3_p4 >= -60
 sep_AA_p7_q4_A4_A1: + 1 t_p7 - 1 t_p4 - 76 ya_A4_p7 - 76 ya_A1_p4 >= -76
 sep_AA_p7_q4_A4_A2: + 1 t_p7 - 1 t_p4 - 101 ya_A4_p7 - 101 ya_A2_p4 >= -101
 sep_AA_p7_q4_A4_A3: + 1 t_p7 - 1 t_p4 - 76 ya_A4_p7 - 76 ya_A3_p4 >= -76
 sep_DA_p7_q4_A4_D1: + 1 t_p7 - 1 t_p4 - 99 ya_A4_p7 - 99 yd_D1_p4 >= -99
 sep_DA_p7_q4_A4_D2: + 1 t_p7 - 1 t_p4 - 99 ya_A4_p7 - 99 yd_D2_p4 >= -99
 sep_DA_p7_q4_A4_D3: + 1 t_p7 - 1 t_p4 - 99 ya_A4_p7 - 99 yd_D3_p4 >= -99
 sep_AD_p7_q4_D2_A1: + 1 t_p7 - 1 t_p4 - 60 yd_D2_p7 - 60 ya_A1_p4 >= -60
 sep_AD_p7_q4_D2_A2: + 1 t_p7 - 1 t_p4 - 60 yd_D2_p7 - 60 ya_A2_p4 >= -60
 sep_AD_p7_q4_D2_A3: + 1 t_p7 - 1 t_p4 - 60 yd_D2_p7 - 60 ya_A3_p4 >= -60
 sep_DD_p7_q4_D2_D1: + 1 t_p7 - 1 t_p4 - 60 yd_D2_p7 - 60 yd_D1_p4 >= -60
 sep_AD_p7_q4_D2_A4: + 1 t_p7 - 1 t_p4 - 60 yd_D2_p7 - 60 ya_A4_p4 >= -60
 sep_DD_p7_q4_D2_D3: + 1 t_p7 - 1 t_p4 - 60 yd_D2_p7 - 60 yd_D3_p4 >= -60
 sep_AD_p7_q4_D3_A1: + 1 t_p7 - 1 t_p4 - 60 yd_D3_p7 - 60 ya_A1_p4 >= -60
 sep_AD_p7_q4_D3_A2: + 1 t_p7 - 1 t_p4 - 60 yd_D3_p7 - 60 ya_A2_p4 >= -60
 sep_AD_p7_q4_D3_A3: + 1 t_p7 - 1 t_p4 - 60 yd_D3_p7 - 60 ya_A3_p4 >= -60
 sep_DD_p7_q4_D3_D1: + 1 t_p7 - 1 t_p4 - 60 yd_D3_p7 - 60 yd_D1_p4 >= -60
 sep_AD_p7_q4_D3_A4: + 1 t_p7 - 1 t_p4 - 60 yd_D3_p7 - 60 ya_A4_p4 >= -60
 sep_DD_p7_q4_D3_D2: + 1 t_p7 - 1 t_p4 - 60 yd_D3_p7 - 60 yd_D2_p4 >= -60
 sep_AD_p7_q4_D4_A1: + 1 t_p7 - 1 t_p4 - 60 yd_D4_p7 - 60 ya_A1_p4 >= -60
 sep_AD_p7_q4_D4_A2: + 1 t_p7 - 1 t_p4 - 60 yd_D4_p7 - 60 ya_A2_p4 >= -60
 sep_AD_p7_q4_D4_A3: + 1 t_p7 - 1 t_p4 - 60 yd_D4_p7 - 60 ya_A3_p4 >= -60
 sep_DD_p7_q4_D4_D1: + 1 t_p7 - 1 t_p4 - 60 yd_D4_p7 - 60 yd_D1_p4 >= -60
 sep_AD_p7_q4_D4_A4: + 1 t_p7 - 1 t_p4 - 60 yd_D4_p7 - 60 ya_A4_p4 >= -60
 sep_DD_p7_q4_D4_D2: + 1 t_p7 - 1 t_p4 - 60 yd_D4_p7 - 60 yd_D2_p4 >= -60
 sep_DD_p7_q4_D4_D3: + 1 t_p7 - 1 t_p4 - 60 yd_D4_p7 - 60 yd_D3_p4 >= -60
 sep_AD_p7_q3_D1_A1: + 1 t_p7 - 1 t_p3 - 60 yd_D1_p7 - 60 ya_A1_p3 >= -60
 sep_AD_p7_q3_D1_A2: + 1 t_p7 - 1 t_p3 - 60 yd_D1_p7 - 60 ya_A2_p3 >= -60
 sep_AD_p7_q3_D1_A3: + 1 t_p7 - 1 t_p3 - 60 yd_D1_p7 - 60 ya_A3_p3 >= -60
 sep_AD_p7_q3_D1_A4: + 1 t_p7 - 1 t_p3 - 60 yd_D1_p7 - 60 ya_A4_p3 >= -60
 sep_DD_p7_q3_D1_D2: + 1 t_p7 - 1 t_p3 - 60 yd_D1_p7 - 60 yd_D2_p3 >= -60
 sep_AA_p7_q3_A4_A1: + 1 t_p7 - 1 t_p3 - 76 ya_A4_p7 - 76 ya_A1_p3 >= -76
 sep_AA_p7_q3_A4_A2: + 1 t_p7 - 1 t_p3 - 101 ya_A4_p7 - 101 ya_A2_p3 >= -101
 sep_AA_p7_q3_A4_A3: + 1 t_p7 - 1 t_p3 - 76 ya_A4_p7 - 76 ya_A3_p3 >= -76
 sep_DA_p7_q3_A4_D1: + 1 t_p7 - 1 t_p3 - 99 ya_A4_p7 - 99 yd_D1_p3 >= -99
 sep_DA_p7_q3_A4_D2: + 1 t_p7 - 1 t_p3 - 99 ya_A4_p7 - 99 yd_D2_p3 >= -99
 sep_AD_p7_q3_D2_A1: + 1 t_p7 - 1 t_p3 - 60 yd_D2_p7 - 60 ya_A1_p3 >= -60
 sep_AD_p7_q3_D2_A2: + 1 t_p7 - 1 t_p3 - 60 yd_D2_p7 - 60 ya_A2_p3 >= -60
 sep_AD_p7_q3_D2_A3: + 1 t_p7 - 1 t_p3 - 60 yd_D2_p7 - 60 ya_A3_p3 >= -60
 sep_DD_p7_q3_D2_D1: + 1 t_p7 - 1 t_p3 - 60 yd_D2_p7 - 60 yd_D1_p3 >= -60
 sep_AD_p7_q3_D2_A4: + 1 t_p7 - 1 t_p3 - 60 yd_D2_p7 - 60 ya_A4_p3 >= -60
 sep_AD_p7_q3_D3_A1: + 1 t_p7 - 1 t_p3 - 60 yd_D3_p7 - 60 ya_A1_p3 >= -60
 sep_AD_p7_q3_D3_A2: + 1 t_p7 - 1 t_p3 - 60 yd_D3_p7 - 60 ya_A2_p3 >= -60
 sep_AD_p7_q3_D3_A3: + 1 t_p7 - 1 t_p3 - 60 yd_D3_p7 - 60 ya_A3_p3 >= -60
 sep_DD_p7_q3_D3_D1: + 1 t_p7 - 1 t_p3 - 60 yd_D3_p7 - 60 yd_D1_p3 >= -60
 sep_AD_p7_q3_D3_A4: + 1 t_p7 - 1 t_p3 - 60 yd_D3_p7 - 60 ya_A4_p3 >= -60
 sep_DD_p7_q3_D3_D2: + 1 t_p7 - 1 t_p3 - 60 yd_D3_p7 - 60 yd_D2_p3 >= -60
 sep_AD_p7_q3_D4_A1: + 1 t_p7 - 1 t_p3 - 60 yd_D4_p7 - 60 ya_A1_p3 >= -60
 sep_AD_p7_q3_D4_A2: + 1 t_p7 - 1 t_p3 - 60 yd_D4_p7 - 60 ya_A2_p3 >= -60
 sep_AD_p7_q3_D4_A3: + 1 t_p7 - 1 t_p3 - 60 yd_D4_p7 - 60 ya_A3_p3 >= -60
 sep_DD_p7_q3_D4_D1: + 1 t_p7 - 1 t_p3 - 60 yd_D4_p7 - 60 yd_D1_p3 >= -60
 sep_AD_p7_q3_D4_A4: + 1 t_p7 - 1 t_p3 - 60 yd_D4_p7 - 60 ya_A4_p3 >= -60
 sep_DD_p7_q3_D4_D2: + 1 t_p7 - 1 t_p3 - 60 yd_D4_p7 - 60 yd_D2_p3 >= -60
 sep_AD_p7_q2_D1_A1: + 1 t_p7 - 1 t_p2 - 60 yd_D1_p7 - 60 ya_A1_p2 >= -60
 sep_AD_p7_q2_D1_A2: + 1 t_p7 - 1 t_p2 - 60 yd_D1_p7 - 60 ya_A2_p2 >= -60
 sep_AD_p7_q2_D1_A3: + 1 t_p7 - 1 t_p2 - 60 yd_D1_p7 - 60 ya_A3_p2 >= -60
 sep_AD_p7_q2_D1_A4: + 1 t_p7 - 1 t_p2 - 60 yd_D1_p7 - 60 ya_A4_p2 >= -60
 sep_AA_p7_q2_A4_A1: + 1 t_p7 - 1 t_p2 - 76 ya_A4_p7 - 76 ya_A1_p2 >= -76
 sep_AA_p7_q2_A4_A2: + 1 t_p7 - 1 t_p2 - 101 ya_A4_p7 - 101 ya_A2_p2 >= -101
 sep_AA_p7_q2_A4_A3: + 1 t_p7 - 1 t_p2 - 76 ya_A4_p7 - 76 ya_A3_p2 >= -76
 sep_DA_p7_q2_A4_D1: + 1 t_p7 - 1 t_p2 - 99 ya_A4_p7 - 99 yd_D1_p2 >= -99
 sep_AD_p7_q2_D2_A1: + 1 t_p7 - 1 t_p2 - 60 yd_D2_p7 - 60 ya_A1_p2 >= -60
 sep_AD_p7_q2_D2_A2: + 1 t_p7 - 1 t_p2 - 60 yd_D2_p7 - 60 ya_A2_p2 >= -60
 sep_AD_p7_q2_D2_A3: + 1 t_p7 - 1 t_p2 - 60 yd_D2_p7 - 60 ya_A3_p2 >= -60
 sep_DD_p7_q2_D2_D1: + 1 t_p7 - 1 t_p2 - 60 yd_D2_p7 - 60 yd_D1_p2 >= -60
 sep_AD_p7_q2_D2_A4: + 1 t_p7 - 1 t_p2 - 60 yd_D2_p7 - 60 ya_A4_p2 >= -60
 sep_AD_p7_q2_D3_A1: + 1 t_p7 - 1 t_p2 - 60 yd_D3_p7 - 60 ya_A1_p2 >= -60
 sep_AD_p7_q2_D3_A2: + 1 t_p7 - 1 t_p2 - 60 yd_D3_p7 - 60 ya_A2_p2 >= -60
 sep_AD_p7_q2_D3_A3: + 1 t_p7 - 1 t_p2 - 60 yd_D3_p7 - 60 ya_A3_p2 >= -60
 sep_DD_p7_q2_D3_D1: + 1 t_p7 - 1 t_p2 - 60 yd_D3_p7 - 60 yd_D1_p2 >= -60
 sep_AD_p7_q2_D3_A4: + 1 t_p7 - 1 t_p2 - 60 yd_D3_p7 - 60 ya_A4_p2 >= -60
 sep_AD_p7_q2_D4_A1: + 1 t_p7 - 1 t_p2 - 60 yd_D4_p7 - 60 ya_A1_p2 >= -60
 sep_AD_p7_q2_D4_A2: + 1 t_p7 - 1 t_p2 - 60 yd_D4_p7 - 60 ya_A2_p2 >= -60
 sep_AD_p7_q2_D4_A3: + 1 t_p7 - 1 t_p2 - 60 yd_D4_p7 - 60 ya_A3_p2 >= -60
 sep_DD_p7_q2_D4_D1: + 1 t_p7 - 1 t_p2 - 60 yd_D4_p7 - 60 yd_D1_p2 >= -60
 sep_AD_p7_q2_D4_A4: + 1 t_p7 - 1 t_p2 - 60 yd_D4_p7 - 60 ya_A4_p2 >= -60
 sep_AD_p7_q1_D1_A1: + 1 t_p7 - 1 t_p1 - 60 yd_D1_p7 - 60 ya_A1_p1 >= -60
 sep_AD_p7_q1_D1_A2: + 1 t_p7 - 1 t_p1 - 60 yd_D1_p7 - 60 ya_A2_p1 >= -60
 sep_AD_p7_q1_D1_A3: + 1 t_p7 - 1 t_p1 - 60 yd_D1_p7 - 60 ya_A3_p1 >= -60
 sep_AA_p7_q1_A4_A1: + 1 t_p7 - 1 t_p1 - 76 ya_A4_p7 - 76 ya_A1_p1 >= -76
 sep_AA_p7_q1_A4_A2: + 1 t_p7 - 1 t_p1 - 101 ya_A4_p7 - 101 ya_A2_p1 >= -101
 sep_AA_p7_q1_A4_A3: + 1 t_p7 - 1 t_p1 - 76 ya_A4_p7 - 76 ya_A3_p1 >= -76
 sep_DA_p7_q1_A4_D1: + 1 t_p7 - 1 t_p1 - 99 ya_A4_p7 - 99 yd_D1_p1 >= -99
 sep_AD_p7_q1_D2_A1: + 1 t_p7 - 1 t_p1 - 60 yd_D2_p7 - 60 ya_A1_p1 >= -60
 sep_AD_p7_q1_D2_A2: + 1 t_p7 - 1 t_p1 - 60 yd_D2_p7 - 60 ya_A2_p1 >= -60
 sep_AD_p7_q1_D2_A3: + 1 t_p7 - 1 t_p1 - 60 yd_D2_p7 - 60 ya_A3_p1 >= -60
 sep_DD_p7_q1_D2_D1: + 1 t_p7 - 1 t_p1 - 60 yd_D2_p7 - 60 yd_D1_p1 >= -60
 sep_AD_p7_q1_D3_A1: + 1 t_p7 - 1 t_p1 - 60 yd_D3_p7 - 60 ya_A1_p1 >= -60
 sep_AD_p7_q1_D3_A2: + 1 t_p7 - 1 t_p1 - 60 yd_D3_p7 - 60 ya_A2_p1 >= -60
 sep_AD_p7_q1_D3_A3: + 1 t_p7 - 1 t_p1 - 60 yd_D3_p7 - 60 ya_A3_p1 >= -60
 sep_DD_p7_q1_D3_D1: + 1 t_p7 - 1 t_p1 - 60 yd_D3_p7 - 60 yd_D1_p1 >= -60
 sep_AD_p7_q1_D4_A1: + 1 t_p7 - 1 t_p1 - 60 yd_D4_p7 - 60 ya_A1_p1 >= -60
 sep_AD_p7_q1_D4_A2: + 1 t_p7 - 1 t_p1 - 60 yd_D4_p7 - 60 ya_A2_p1 >= -60
 sep_AD_p7_q1_D4_A3: + 1 t_p7 - 1 t_p1 - 60 yd_D4_p7 - 60 ya_A3_p1 >= -60
 sep_DD_p7_q1_D4_D1: + 1 t_p7 - 1 t_p1 - 60 yd_D4_p7 - 60 yd_D1_p1 >= -60
 sep_DA_p8_q7_A4_D1: + 1 t_p8 - 1 t_p7 - 99 ya_A4_p8 - 99 yd_D1_p7 >= -99
 sep_DA_p8_q7_A4_D2: + 1 t_p8 - 1 t_p7 - 99 ya_A4_p8 - 99 yd_D2_p7 >= -99
 sep_DA_p8_q7_A4_D3: + 1 t_p8 - 1 t_p7 - 99 ya_A4_p8 - 99 yd_D3_p7 >= -99
 sep_DA_p8_q7_A4_D4: + 1 t_p8 - 1 t_p7 - 99 ya_A4_p8 - 99 yd_D4_p7 >= -99
 sep_DD_p8_q7_D2_D1: + 1 t_p8 - 1 t_p7 - 60 yd_D2_p8 - 60 yd_D1_p7 >= -60
 sep_AD_p8_q7_D2_A4: + 1 t_p8 - 1 t_p7 - 60 yd_D2_p8 - 60 ya_A4_p7 >= -60
 sep_DD_p8_q7_D2_D3: + 1 t_p8 - 1 t_p7 - 60 yd_D2_p8 - 60 yd_D3_p7 >= -60
 sep_DD_p8_q7_D2_D4: + 1 t_p8 - 1 t_p7 - 60 yd_D2_p8 - 60 yd_D4_p7 >= -60
 sep_DD_p8_q7_D3_D1: + 1 t_p8 - 1 t_p7 - 60 yd_D3_p8 - 60 yd_D1_p7 >= -60
 sep_AD_p8_q7_D3_A4: + 1 t_p8 - 1 t_p7 - 60 yd_D3_p8 - 60 ya_A4_p7 >= -60
 sep_DD_p8_q7_D3_D2: + 1 t_p8 - 1 t_p7 - 60 yd_D3_p8 - 60 yd_D2_p7 >= -60
 sep_DD_p8_q7_D3_D4: + 1 t_p8 - 1 t_p7 - 60 yd_D3_p8 - 60 yd_D4_p7 >= -60
 sep_DD_p8_q7_D4_D1: + 1 t_p8 - 1 t_p7 - 60 yd_D4_p8 - 60 yd_D1_p7 >= -60
 sep_AD_p8_q7_D4_A4: + 1 t_p8 - 1 t_p7 - 60 yd_D4_p8 - 60 ya_A4_p7 >= -60
 sep_DD_p8_q7_D4_D2: + 1 t_p8 - 1 t_p7 - 60 yd_D4_p8 - 60 yd_D2_p7 >= -60
 sep_DD_p8_q7_D4_D3: + 1 t_p8 - 1 t_p7 - 60 yd_D4_p8 - 60 yd_D3_p7 >= -60
 sep_AA_p8_q6_A4_A3: + 1 t_p8 - 1 t_p6 - 76 ya_A4_p8 - 76 ya_A3_p6 >= -76
 sep_DA_p8_q6_A4_D1: + 1 t_p8 - 1 t_p6 - 99 ya_A4_p8 - 99 yd_D1_p6 >= -99
 sep_DA_p8_q6_A4_D2: + 1 t_p8 - 1 t_p6 - 99 ya_A4_p8 - 99 yd_D2_p6 >= -99
 sep_DA_p8_q6_A4_D3: + 1 t_p8 - 1 t_p6 - 99 ya_A4_p8 - 99 yd_D3_p6 >= -99
 sep_DA_p8_q6_A4_D4: + 1 t_p8 - 1 t_p6 - 99 ya_A4_p8 - 99 yd_D4_p6 >= -99
 sep_AD_p8_q6_D2_A3: + 1 t_p8 - 1 t_p6 - 60 yd_D2_p8 - 60 ya_A3_p6 >= -60
 sep_DD_p8_q6_D2_D1: + 1 t_p8 - 1 t_p6 - 60 yd_D2_p8 - 60 yd_D1_p6 >= -60
 sep_AD_p8_q6_D2_A4: + 1 t_p8 - 1 t_p6 - 60 yd_D2_p8 - 60 ya_A4_p6 >= -60
 sep_DD_p8_q6_D2_D3: + 1 t_p8 - 1 t_p6 - 60 yd_D2_p8 - 60 yd_D3_p6 >= -60
 sep_DD_p8_q6_D2_D4: + 1 t_p8 - 1 t_p6 - 60 yd_D2_p8 - 60 yd_D4_p6 >= -60
 sep_AD_p8_q6_D3_A3: + 1 t_p8 - 1 t_p6 - 60 yd_D3_p8 - 60 ya_A3_p6 >= -60
 sep_DD_p8_q6_D3_D1: + 1 t_p8 - 1 t_p6 - 60 yd_D3_p8 - 60 yd_D1_p6 >= -60
 sep_AD_p8_q6_D3_A4: + 1 t_p8 - 1 t_p6 - 60 yd_D3_p8 - 60 ya_A4_p6 >= -60
 sep_DD_p8_q6_D3_D2: + 1 t_p8 - 1 t_p6 - 60 yd_D3_p8 - 60 yd_D2_p6 >= -60
 sep_DD_p8_q6_D3_D4: + 1 t_p8 - 1 t_p6 - 60 yd_D3_p8 - 60 yd_D4_p6 >= -60
 sep_AD_p8_q6_D4_A3: + 1 t_p8 - 1 t_p6 - 60 yd_D4_p8 - 60 ya_A3_p6 >= -60
 sep_DD_p8_q6_D4_D1: + 1 t_p8 - 1 t_p6 - 60 yd_D4_p8 - 60 yd_D1_p6 >= -60
 sep_AD_p8_q6_D4_A4: + 1 t_p8 - 1 t_p6 - 60 yd_D4_p8 - 60 ya_A4_p6 >= -60
 sep_DD_p8_q6_D4_D2: + 1 t_p8 - 1 t_p6 - 60 yd_D4_p8 - 60 yd_D2_p6 >= -60
 sep_DD_p8_q6_D4_D3: + 1 t_p8 - 1 t_p6 - 60 yd_D4_p8 - 60 yd_D3_p6 >= -60
 sep_AA_p8_q5_A4_A2: + 1 t_p8 - 1 t_p5 - 101 ya_A4_p8 - 101 ya_A2_p5 >= -101
 sep_AA_p8_q5_A4_A3: + 1 t_p8 - 1 t_p5 - 76 ya_A4_p8 - 76 ya_A3_p5 >= -76
 sep_DA_p8_q5_A4_D1: + 1 t_p8 - 1 t_p5 - 99 ya_A4_p8 - 99 yd_D1_p5 >= -99
 sep_DA_p8_q5_A4_D2: + 1 t_p8 - 1 t_p5 - 99 ya_A4_p8 - 99 yd_D2_p5 >= -99
 sep_DA_p8_q5_A4_D3: + 1 t_p8 - 1 t_p5 - 99 ya_A4_p8 - 99 yd_D3_p5 >= -99
 sep_DA_p8_q5_A4_D4: + 1 t_p8 - 1 t_p5 - 99 ya_A4_p8 - 99 yd_D4_p5 >= -99
 sep_AD_p8_q5_D2_A2: + 1 t_p8 - 1 t_p5 - 60 yd_D2_p8 - 60 ya_A2_p5 >= -60
 sep_AD_p8_q5_D2_A3: + 1 t_p8 - 1 t_p5 - 60 yd_D2_p8 - 60 ya_A3_p5 >= -60
 sep_DD_p8_q5_D2_D1: + 1 t_p8 - 1 t_p5 - 60 yd_D2_p8 - 60 yd_D1_p5 >= -60
 sep_AD_p8_q5_D2_A4: + 1 t_p8 - 1 t_p5 - 60 yd_D2_p8 - 60 ya_A4_p5 >= -60
 sep_DD_p8_q5_D2_D3: + 1 t_p8 - 1 t_p5 - 60 yd_D2_p8 - 60 yd_D3_p5 >= -60
 sep_DD_p8_q5_D2_D4: + 1 t_p8 - 1 t_p5 - 60 yd_D2_p8 - 60 yd_D4_p5 >= -60
 sep_AD_p8_q5_D3_A2: + 1 t_p8 - 1 t_p5 - 60 yd_D3_p8 - 60 ya_A2_p5 >= -60
 sep_AD_p8_q5_D3_A3: + 1 t_p8 - 1 t_p5 - 60 yd_D3_p8 - 60 ya_A3_p5 >= -60
 sep_DD_p8_q5_D3_D1: + 1 t_p8 - 1 t_p5 - 60 yd_D3_p8 - 60 yd_D1_p5 >= -60
 sep_AD_p8_q5_D3_A4: + 1 t_p8 - 1 t_p5 - 60 yd_D3_p8 - 60 ya_A4_p5 >= -60
 sep_DD_p8_q5_D3_D2: + 1 t_p8 - 1 t_p5 - 60 yd_D3_p8 - 60 yd_D2_p5 >= -60
 sep_DD_p8_q5_D3_D4: + 1 t_p8 - 1 t_p5 - 60 yd_D3_p8 - 60 yd_D4_p5 >= -60
 sep_AD_p8_q5_D4_A2: + 1 t_p8 - 1 t_p5 - 60 yd_D4_p8 - 60 ya_A2_p5 >= -60
 sep_AD_p8_q5_D4_A3: + 1 t_p8 - 1 t_p5 - 60 yd_D4_p8 - 60 ya_A3_p5 >= -60
 sep_DD_p8_q5_D4_D1: + 1 t_p8 - 1 t_p5 - 60 yd_D4_p8 - 60 yd_D1_p5 >= -60
 sep_AD_p8_q5_D4_A4: + 1 t_p8 - 1 t_p5 - 60 yd_D4_p8 - 60 ya_A4_p5 >= -60
 sep_DD_p8_q5_D4_D2: + 1 t_p8 - 1 t_p5 - 60 yd_D4_p8 - 60 yd_D2_p5 >= -60
 sep_DD_p8_q5_D4_D3: + 1 t_p8 - 1 t_p5 - 60 yd_D4_p8 - 60 yd_D3_p5 >= -60
 sep_AA_p8_q4_A4_A1: + 1 t_p8 - 1 t_p4 - 76 ya_A4_p8 - 76 ya_A1_p4 >= -76
 sep_AA_p8_q4_A4_A2: + 1 t_p8 - 1 t_p4 - 101 ya_A4_p8 - 101 ya_A2_p4 >= -101
 sep_AA_p8_q4_A4_A3: + 1 t_p8 - 1 t_p4 - 76 ya_A4_p8 - 76 ya_A3_p4 >= -76
 sep_DA_p8_q4_A4_D1: + 1 t_p8 - 1 t_p4 - 99 ya_A4_p8 - 99 yd_D1_p4 >= -99
 sep_DA_p8_q4_A4_D2: + 1 t_p8 - 1 t_p4 - 99 ya_A4_p8 - 99 yd_D2_p4 >= -99
 sep_DA_p8_q4_A4_D3: + 1 t_p8 - 1 t_p4 - 99 ya_A4_p8 - 99 yd_D3_p4 >= -99
 sep_AD_p8_q4_D2_A1: + 1 t_p8 - 1 t_p4 - 60 yd_D2_p8 - 60 ya_A1_p4 >= -60
 sep_AD_p8_q4_D2_A2: + 1 t_p8 - 1 t_p4 - 60 yd_D2_p8 - 60 ya_A2_p4 >= -60
 sep_AD_p8_q4_D2_A3: + 1 t_p8 - 1 t_p4 - 60 yd_D2_p8 - 60 ya_A3_p4 >= -60
 sep_DD_p8_q4_D2_D1: + 1 t_p8 - 1 t_p4 - 60 yd_D2_p8 - 60 yd_D1_p4 >= -60
 sep_AD_p8_q4_D2_A4: + 1 t_p8 - 1 t_p4 - 60 yd_D2_p8 - 60 ya_A4_p4 >= -60
 sep_DD_p8_q4_D2_D3: + 1 t_p8 - 1 t_p4 - 60 yd_D2_p8 - 60 yd_D3_p4 >= -60
 sep_AD_p8_q4_D3_A1: + 1 t_p8 - 1 t_p4 - 60 yd_D3_p8 - 60 ya_A1_p4 >= -60
 sep_AD_p8_q4_D3_A2: + 1 t_p8 - 1 t_p4 - 60 yd_D3_p8 - 60 ya_A2_p4 >= -60
 sep_AD_p8_q4_D3_A3: + 1 t_p8 - 1 t_p4 - 60 yd_D3_p8 - 60 ya_A3_p4 >= -60
 sep_DD_p8_q4_D3_D1: + 1 t_p8 - 1 t_p4 - 60 yd_D3_p8 - 60 yd_D1_p4 >= -60
 sep_AD_p8_q4_D3_A4: + 1 t_p8 - 1 t_p4 - 60 yd_D3_p8 - 60 ya_A4_p4 >= -60
 sep_DD_p8_q4_D3_D2: + 1 t_p8 - 1 t_p4 - 60 yd_D3_p8 - 60 yd_D2_p4 >= -60
 sep_AD_p8_q4_D4_A1: + 1 t_p8 - 1 t_p4 - 60 yd_D4_p8 - 60 ya_A1_p4 >= -60
 sep_AD_p8_q4_D4_A2: + 1 t_p8 - 1 t_p4 - 60 yd_D4_p8 - 60 ya_A2_p4 >= -60
 sep_AD_p8_q4_D4_A3: + 1 t_p8 - 1 t_p4 - 60 yd_D4_p8 - 60 ya_A3_p4 >= -60
 sep_DD_p8_q4_D4_D1: + 1 t_p8 - 1 t_p4 - 60 yd_D4_p8 - 60 yd_D1_p4 >= -60
 sep_AD_p8_q4_D4_A4: + 1 t_p8 - 1 t_p4 - 60 yd_D4_p8 - 60 ya_A4_p4 >= -60
 sep_DD_p8_q4_D4_D2: + 1 t_p8 - 1 t_p4 - 60 yd_D4_p8 - 60 yd_D2_p4 >= -60
 sep_DD_p8_q4_D4_D3: + 1 t_p8 - 1 t_p4 - 60 yd_D4_p8 - 60 yd_D3_p4 >= -60
 sep_AA_p8_q3_A4_A1: + 1 t_p8 - 1 t_p3 - 76 ya_A4_p8 - 76 ya_A1_p3 >= -76
 sep_AA_p8_q3_A4_A2: + 1 t_p8 - 1 t_p3 - 101 ya_A4_p8 - 101 ya_A2_p3 >= -101
 sep_AA_p8_q3_A4_A3: + 1 t_p8 - 1 t_p3 - 76 ya_A4_p8 - 76 ya_A3_p3 >= -76
 sep_DA_p8_q3_A4_D1: + 1 t_p8 - 1 t_p3 - 99 ya_A4_p8 - 99 yd_D1_p3 >= -99
 sep_DA_p8_q3_A4_D2: + 1 t_p8 - 1 t_p3 - 99 ya_A4_p8 - 99 yd_D2_p3 >= -99
 sep_AD_p8_q3_D2_A1: + 1 t_p8 - 1 t_p3 - 60 yd_D2_p8 - 60 ya_A1_p3 >= -60
 sep_AD_p8_q3_D2_A2: + 1 t_p8 - 1 t_p3 - 60 yd_D2_p8 - 60 ya_A2_p3 >= -60
 sep_AD_p8_q3_D2_A3: + 1 t_p8 - 1 t_p3 - 60 yd_D2_p8 - 60 ya_A3_p3 >= -60
 sep_DD_p8_q3_D2_D1: + 1 t_p8 - 1 t_p3 - 60 yd_D2_p8 - 60 yd_D1_p3 >= -60
 sep_AD_p8_q3_D2_A4: + 1 t_p8 - 1 t_p3 - 60 yd_D2_p8 - 60 ya_A4_p3 >= -60
 sep_AD_p8_q3_D3_A1: + 1 t_p8 - 1 t_p3 - 60 yd_D3_p8 - 60 ya_A1_p3 >= -60
 sep_AD_p8_q3_D3_A2: + 1 t_p8 - 1 t_p3 - 60 yd_D3_p8 - 60 ya_A2_p3 >= -60
 sep_AD_p8_q3_D3_A3: + 1 t_p8 - 1 t_p3 - 60 yd_D3_p8 - 60 ya_A3_p3 >= -60
 sep_DD_p8_q3_D3_D1: + 1 t_p8 - 1 t_p3 - 60 yd_D3_p8 - 60 yd_D1_p3 >= -60
 sep_AD_p8_q3_D3_A4: + 1 t_p8 - 1 t_p3 - 60 yd_D3_p8 - 60 ya_A4_p3 >= -60
 sep_DD_p8_q3_D3_D2: + 1 t_p8 - 1 t_p3 - 60 yd_D3_p8 - 60 yd_D2_p3 >= -60
 sep_AD_p8_q3_D4_A1: + 1 t_p8 - 1 t_p3 - 60 yd_D4_p8 - 60 ya_A1_p3 >= -60
 sep_AD_p8_q3_D4_A2: + 1 t_p8 - 1 t_p3 - 60 yd_D4_p8 - 60 ya_A2_p3 >= -60
 sep_AD_p8_q3_D4_A3: + 1 t_p8 - 1 t_p3 - 60 yd_D4_p8 - 60 ya_A3_p3 >= -60
 sep_DD_p8_q3_D4_D1: + 1 t_p8 - 1 t_p3 - 60 yd_D4_p8 - 60 yd_D1_p3 >= -60
 sep_AD_p8_q3_D4_A4: + 1 t_p8 - 1 t_p3 - 60 yd_D4_p8 - 60 ya_A4_p3 >= -60
 sep_DD_p8_q3_D4_D2: + 1 t_p8 - 1 t_p3 - 60 yd_D4_p8 - 60 yd_D2_p3 >= -60
 sep_AA_p8_q2_A4_A1: + 1 t_p8 - 1 t_p2 - 76 ya_A4_p8 - 76 ya_A1_p2 >= -76
 sep_AA_p8_q2_A4_A2: + 1 t_p8 - 1 t_p2 - 101 ya_A4_p8 - 101 ya_A2_p2 >= -101
 sep_AA_p8_q2_A4_A3: + 1 t_p8 - 1 t_p2 - 76 ya_A4_p8 - 76 ya_A3_p2 >= -76
 sep_DA_p8_q2_A4_D1: + 1 t_p8 - 1 t_p2 - 99 ya_A4_p8 - 99 yd_D1_p2 >= -99
 sep_AD_p8_q2_D2_A1: + 1 t_p8 - 1 t_p2 - 60 yd_D2_p8 - 60 ya_A1_p2 >= -60
 sep_AD_p8_q2_D2_A2: + 1 t_p8 - 1 t_p2 - 60 yd_D2_p8 - 60 ya_A2_p2 >= -60
 sep_AD_p8_q2_D2_A3: + 1 t_p8 - 1 t_p2 - 60 yd_D2_p8 - 60 ya_A3_p2 >= -60
 sep_DD_p8_q2_D2_D1: + 1 t_p8 - 1 t_p2 - 60 yd_D2_p8 - 60 yd_D1_p2 >= -60
 sep_AD_p8_q2_D2_A4: + 1 t_p8 - 1 t_p2 - 60 yd_D2_p8 - 60 ya_A4_p2 >= -60
 sep_AD_p8_q2_D3_A1: + 1 t_p8 - 1 t_p2 - 60 yd_D3_p8 - 60 ya_A1_p2 >= -60
 sep_AD_p8_q2_D3_A2: + 1 t_p8 - 1 t_p2 - 60 yd_D3_p8 - 60 ya_A2_p2 >= -60
 sep_AD_p8_q2_D3_A3: + 1 t_p8 - 1 t_p2 - 60 yd_D3_p8 - 60 ya_A3_p2 >= -60
 sep_DD_p8_q2_D3_D1: + 1 t_p8 - 1 t_p2 - 60 yd_D3_p8 - 60 yd_D1_p2 >= -60
 sep_AD_p8_q2_D3_A4: + 1 t_p8 - 1 t_p2 - 60 yd_D3_p8 - 60 ya_A4_p2 >= -60
 sep_AD_p8_q2_D4_A1: + 1 t_p8 - 1 t_p2 - 60 yd_D4_p8 - 60 ya_A1_p2 >= -60
 sep_AD_p8_q2_D4_A2: + 1 t_p8 - 1 t_p2 - 60 yd_D4_p8 - 60 ya_A2_p2 >= -60
 sep_AD_p8_q2_D4_A3: + 1 t_p8 - 1 t_p2 - 60 yd_D4_p8 - 60 ya_A3_p2 >= -60
 sep_DD_p8_q2_D4_D1: + 1 t_p8 - 1 t_p2 - 60 yd_D4_p8 - 60 yd_D1_p2 >= -60
 sep_AD_p8_q2_D4_A4: + 1 t_p8 - 1 t_p2 - 60 yd_D4_p8 - 60 ya_A4_p2 >= -60
 sep_AA_p8_q1_A4_A1: + 1 t_p8 - 1 t_p1 - 76 ya_A4_p8 - 76 ya_A1_p1 >= -76
 sep_AA_p8_q1_A4_A2: + 1 t_p8 - 1 t_p1 - 101 ya_A4_p8 - 101 ya_A2_p1 >= -101
 sep_AA_p8_q1_A4_A3: + 1 t_p8 - 1 t_p1 - 76 ya_A4_p8 - 76 ya_A3_p1 >= -76
 sep_DA_p8_q1_A4_D1: + 1 t_p8 - 1 t_p1 - 99 ya_A4_p8 - 99 yd_D1_p1 >= -99
 sep_AD_p8_q1_D2_A1: + 1 t_p8 - 1 t_p1 - 60 yd_D2_p8 - 60 ya_A1_p1 >= -60
 sep_AD_p8_q1_D2_A2: + 1 t_p8 - 1 t_p1 - 60 yd_D2_p8 - 60 ya_A2_p1 >= -60
 sep_AD_p8_q1_D2_A3: + 1 t_p8 - 1 t_p1 - 60 yd_D2_p8 - 60 ya_A3_p1 >= -60
 sep_DD_p8_q1_D2_D1: + 1 t_p8 - 1 t_p1 - 60 yd_D2_p8 - 60 yd_D1_p1 >= -60
 sep_AD_p8_q1_D3_A1: + 1 t_p8 - 1 t_p1 - 60 yd_D3_p8 - 60 ya_A1_p1 >= -60
 sep_AD_p8_q1_D3_A2: + 1 t_p8 - 1 t_p1 - 60 yd_D3_p8 - 60 ya_A2_p1 >= -60
 sep_AD_p8_q1_D3_A3: + 1 t_p8 - 1 t_p1 - 60 yd_D3_p8 - 60 ya_A3_p1 >= -60
 sep_DD_p8_q1_D3_D1: + 1 t_p8 - 1 t_p1 - 60 yd_D3_p8 - 60 yd_D1_p1 >= -60
 sep_AD_p8_q1_D4_A1: + 1 t_p8 - 1 t_p1 - 60 yd_D4_p8 - 60 ya_A1_p1 >= -60
 sep_AD_p8_q1_D4_A2: + 1 t_p8 - 1 t_p1 - 60 yd_D4_p8 - 60 ya_A2_p1 >= -60
 sep_AD_p8_q1_D4_A3: + 1 t_p8 - 1 t_p1 - 60 yd_D4_p8 - 60 ya_A3_p1 >= -60
 sep_DD_p8_q1_D4_D1: + 1 t_p8 - 1 t_p1 - 60 yd_D4_p8 - 60 yd_D1_p1 >= -60
Bounds
 0 <= t_p1 <= 1020
 0 <= t_p2 <= 1020
 0 <= t_p3 <= 1020
 0 <= t_p4 <= 1020
 0 <= t_p5 <= 1020
 0 <= t_p6 <= 1020
 0 <= t_p7 <= 1020
 0 <= t_p8 <= 1020
Binaries
 ya_A1_p1 ya_A1_p2 ya_A1_p3 ya_A1_p4 ya_A1_p5 ya_A1_p6 ya_A1_p7 ya_A1_p8
 psia_A1_R1 ya_A2_p1 ya_A2_p2 ya_A2_p3 ya_A2_p4 ya_A2_p5 ya_A2_p6 ya_A2_p7
 ya_A2_p8 psia_A2_R1 ya_A3_p1 ya_A3_p2 ya_A3_p3 ya_A3_p4 ya_A3_p5 ya_A3_p6
 ya_A3_p7 ya_A3_p8 psia_A3_R1 yd_D1_p1 yd_D1_p2 yd_D1_p3 yd_D1_p4 yd_D1_p5
 yd_D1_p6 yd_D1_p7 yd_D1_p8 psid_D1_R1 ya_A4_p1 ya_A4_p2 ya_A4_p3 ya_A4_p4
 ya_A4_p5 ya_A4_p6 ya_A4_p7 ya_A4_p8 psia_A4_R1 yd_D2_p1 yd_D2_p2 yd_D2_p3
 yd_D2_p4 yd_D2_p5 yd_D2_p6 yd_D2_p7 yd_D2_p8 psid_D2_R1 yd_D3_p1 yd_D3_p2
 yd_D3_p3 yd_D3_p4 yd_D3_p5 yd_D3_p6 yd_D3_p7 yd_D3_p8 psid_D3_R1 yd_D4_p1
 yd_D4_p2 yd_D4_p3 yd_D4_p4 yd_D4_p5 yd_D4_p6 yd_D4_p7 yd_D4_p8 psid_D4_R1
End
