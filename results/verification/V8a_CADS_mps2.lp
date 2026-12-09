\ Model V8a_CADS
\ 18 variables, 57 constraints, objective constant 0.0
Minimize
 obj: + 1 t_p1 + 1 t_p2 + 1 t_p3 - 300 ya_A1_p1 - 300 ya_A1_p2 - 300 ya_A1_p3
   - 300 ya_A2_p1 - 300 ya_A2_p2 - 300 ya_A2_p3 - 300 yd_D1_p1 - 300 yd_D1_p2 - 300 yd_D1_p3
Subject To
 count_arr: + 1 ya_A1_p1 + 1 ya_A1_p2 + 1 ya_A1_p3 + 1 ya_A2_p1 + 1 ya_A2_p2 + 1 ya_A2_p3 = 2
 count_dep: + 1 yd_D1_p1 + 1 yd_D1_p2 + 1 yd_D1_p3 = 1
 one_slot_A1: + 1 ya_A1_p1 + 1 ya_A1_p2 + 1 ya_A1_p3 = 1
 one_slot_A2: + 1 ya_A2_p1 + 1 ya_A2_p2 + 1 ya_A2_p3 = 1
 one_slot_D1: + 1 yd_D1_p1 + 1 yd_D1_p2 + 1 yd_D1_p3 = 1
 one_ac_p1: + 1 ya_A1_p1 + 1 ya_A2_p1 + 1 yd_D1_p1 = 1
 one_ac_p2: + 1 ya_A1_p2 + 1 ya_A2_p2 + 1 yd_D1_p2 = 1
 one_ac_p3: + 1 ya_A1_p3 + 1 ya_A2_p3 + 1 yd_D1_p3 = 1
 rwy_A1: + 1 psia_A1_R1 + 1 psia_A1_R2 - 1 ya_A1_p1 - 1 ya_A1_p2 - 1 ya_A1_p3 = 0
 rwy_A2: + 1 psia_A2_R1 + 1 psia_A2_R2 - 1 ya_A2_p1 - 1 ya_A2_p2 - 1 ya_A2_p3 = 0
 rwy_D1: + 1 psid_D1_R1 + 1 psid_D1_R2 - 1 yd_D1_p1 - 1 yd_D1_p2 - 1 yd_D1_p3 = 0
 closed_arr_R2: + 1 psia_A1_R2 + 1 psia_A2_R2 = 0
 earliest_p1: + 1 t_p1 - 300 ya_A1_p1 - 300 ya_A2_p1 - 300 yd_D1_p1 >= 0
 latest_p1: + 1 t_p1 - 800 ya_A1_p1 - 800 ya_A2_p1 - 800 yd_D1_p1 <= 0
 earliest_p2: + 1 t_p2 - 300 ya_A1_p2 - 300 ya_A2_p2 - 300 yd_D1_p2 >= 0
 latest_p2: + 1 t_p2 - 800 ya_A1_p2 - 800 ya_A2_p2 - 800 yd_D1_p2 <= 0
 earliest_p3: + 1 t_p3 - 300 ya_A1_p3 - 300 ya_A2_p3 - 300 yd_D1_p3 >= 0
 latest_p3: + 1 t_p3 - 800 ya_A1_p3 - 800 ya_A2_p3 - 800 yd_D1_p3 <= 0
 max_shift_A1: + 1 ya_A1_p1 + 1 ya_A1_p2 + 1 ya_A1_p3 = 1
 max_shift_A2: + 1 ya_A2_p1 + 1 ya_A2_p2 + 1 ya_A2_p3 = 1
 max_shift_D1: + 1 yd_D1_p1 + 1 yd_D1_p2 + 1 yd_D1_p3 = 1
 sep_AA_p2_q1_A1_A2_R1_R2: + 1 t_p2 - 1 t_p1 - 69 ya_A1_p2 - 69 ya_A2_p1 - 69 psia_A1_R1 - 69 psia_A2_R1
   + 210 psia_A2_R2 >= -207
 sep_AA_p2_q1_A1_A2_R2_R1: + 1 t_p2 - 1 t_p1 - 69 ya_A1_p2 - 69 ya_A2_p1 - 69 psia_A1_R2 - 69 psia_A2_R2
   + 210 psia_A2_R1 >= -207
 sep_DA_p2_q1_A1_D1_R1_R2: + 1 t_p2 - 1 t_p1 - 99 ya_A1_p2 - 99 yd_D1_p1 - 99 psia_A1_R1 - 99 psid_D1_R1
   + 150 psid_D1_R2 >= -297
 sep_DA_p2_q1_A1_D1_R2_R1: + 1 t_p2 - 1 t_p1 - 99 ya_A1_p2 - 99 yd_D1_p1 - 99 psia_A1_R2 - 99 psid_D1_R2
   + 150 psid_D1_R1 >= -297
 sep_AA_p2_q1_A2_A1_R1_R2: + 1 t_p2 - 1 t_p1 - 174 ya_A2_p2 - 174 ya_A1_p1 - 174 psia_A2_R1 - 174 psia_A1_R1 >= -522
 sep_AA_p2_q1_A2_A1_R2_R1: + 1 t_p2 - 1 t_p1 - 174 ya_A2_p2 - 174 ya_A1_p1 - 174 psia_A2_R2 - 174 psia_A1_R2 >= -522
 sep_DA_p2_q1_A2_D1_R1_R2: + 1 t_p2 - 1 t_p1 - 112 ya_A2_p2 - 112 yd_D1_p1 - 112 psia_A2_R1 - 112 psid_D1_R1
   + 124 psid_D1_R2 >= -336
 sep_DA_p2_q1_A2_D1_R2_R1: + 1 t_p2 - 1 t_p1 - 112 ya_A2_p2 - 112 yd_D1_p1 - 112 psia_A2_R2 - 112 psid_D1_R2
   + 124 psid_D1_R1 >= -336
 sep_AD_p2_q1_D1_A1_R1_R2: + 1 t_p2 - 1 t_p1 - 60 yd_D1_p2 - 60 ya_A1_p1 - 60 psid_D1_R1 - 60 psia_A1_R1
   + 228 psia_A1_R2 >= -180
 sep_AD_p2_q1_D1_A1_R2_R1: + 1 t_p2 - 1 t_p1 - 60 yd_D1_p2 - 60 ya_A1_p1 - 60 psid_D1_R2 - 60 psia_A1_R2
   + 228 psia_A1_R1 >= -180
 sep_AD_p2_q1_D1_A2_R1_R2: + 1 t_p2 - 1 t_p1 - 60 yd_D1_p2 - 60 ya_A2_p1 - 60 psid_D1_R1 - 60 psia_A2_R1
   + 228 psia_A2_R2 >= -180
 sep_AD_p2_q1_D1_A2_R2_R1: + 1 t_p2 - 1 t_p1 - 60 yd_D1_p2 - 60 ya_A2_p1 - 60 psid_D1_R2 - 60 psia_A2_R2
   + 228 psia_A2_R1 >= -180
 sep_AA_p3_q2_A1_A2_R1_R2: + 1 t_p3 - 1 t_p2 - 69 ya_A1_p3 - 69 ya_A2_p2 - 69 psia_A1_R1 - 69 psia_A2_R1
   + 210 psia_A2_R2 >= -207
 sep_AA_p3_q2_A1_A2_R2_R1: + 1 t_p3 - 1 t_p2 - 69 ya_A1_p3 - 69 ya_A2_p2 - 69 psia_A1_R2 - 69 psia_A2_R2
   + 210 psia_A2_R1 >= -207
 sep_DA_p3_q2_A1_D1_R1_R2: + 1 t_p3 - 1 t_p2 - 99 ya_A1_p3 - 99 yd_D1_p2 - 99 psia_A1_R1 - 99 psid_D1_R1
   + 150 psid_D1_R2 >= -297
 sep_DA_p3_q2_A1_D1_R2_R1: + 1 t_p3 - 1 t_p2 - 99 ya_A1_p3 - 99 yd_D1_p2 - 99 psia_A1_R2 - 99 psid_D1_R2
   + 150 psid_D1_R1 >= -297
 sep_AA_p3_q2_A2_A1_R1_R2: + 1 t_p3 - 1 t_p2 - 174 ya_A2_p3 - 174 ya_A1_p2 - 174 psia_A2_R1 - 174 psia_A1_R1 >= -522
 sep_AA_p3_q2_A2_A1_R2_R1: + 1 t_p3 - 1 t_p2 - 174 ya_A2_p3 - 174 ya_A1_p2 - 174 psia_A2_R2 - 174 psia_A1_R2 >= -522
 sep_DA_p3_q2_A2_D1_R1_R2: + 1 t_p3 - 1 t_p2 - 112 ya_A2_p3 - 112 yd_D1_p2 - 112 psia_A2_R1 - 112 psid_D1_R1
   + 124 psid_D1_R2 >= -336
 sep_DA_p3_q2_A2_D1_R2_R1: + 1 t_p3 - 1 t_p2 - 112 ya_A2_p3 - 112 yd_D1_p2 - 112 psia_A2_R2 - 112 psid_D1_R2
   + 124 psid_D1_R1 >= -336
 sep_AD_p3_q2_D1_A1_R1_R2: + 1 t_p3 - 1 t_p2 - 60 yd_D1_p3 - 60 ya_A1_p2 - 60 psid_D1_R1 - 60 psia_A1_R1
   + 228 psia_A1_R2 >= -180
 sep_AD_p3_q2_D1_A1_R2_R1: + 1 t_p3 - 1 t_p2 - 60 yd_D1_p3 - 60 ya_A1_p2 - 60 psid_D1_R2 - 60 psia_A1_R2
   + 228 psia_A1_R1 >= -180
 sep_AD_p3_q2_D1_A2_R1_R2: + 1 t_p3 - 1 t_p2 - 60 yd_D1_p3 - 60 ya_A2_p2 - 60 psid_D1_R1 - 60 psia_A2_R1
   + 228 psia_A2_R2 >= -180
 sep_AD_p3_q2_D1_A2_R2_R1: + 1 t_p3 - 1 t_p2 - 60 yd_D1_p3 - 60 ya_A2_p2 - 60 psid_D1_R2 - 60 psia_A2_R2
   + 228 psia_A2_R1 >= -180
 sep_AA_p3_q1_A1_A2_R1_R2: + 1 t_p3 - 1 t_p1 - 69 ya_A1_p3 - 69 ya_A2_p1 - 69 psia_A1_R1 - 69 psia_A2_R1
   + 210 psia_A2_R2 >= -207
 sep_AA_p3_q1_A1_A2_R2_R1: + 1 t_p3 - 1 t_p1 - 69 ya_A1_p3 - 69 ya_A2_p1 - 69 psia_A1_R2 - 69 psia_A2_R2
   + 210 psia_A2_R1 >= -207
 sep_DA_p3_q1_A1_D1_R1_R2: + 1 t_p3 - 1 t_p1 - 99 ya_A1_p3 - 99 yd_D1_p1 - 99 psia_A1_R1 - 99 psid_D1_R1
   + 150 psid_D1_R2 >= -297
 sep_DA_p3_q1_A1_D1_R2_R1: + 1 t_p3 - 1 t_p1 - 99 ya_A1_p3 - 99 yd_D1_p1 - 99 psia_A1_R2 - 99 psid_D1_R2
   + 150 psid_D1_R1 >= -297
 sep_AA_p3_q1_A2_A1_R1_R2: + 1 t_p3 - 1 t_p1 - 174 ya_A2_p3 - 174 ya_A1_p1 - 174 psia_A2_R1 - 174 psia_A1_R1 >= -522
 sep_AA_p3_q1_A2_A1_R2_R1: + 1 t_p3 - 1 t_p1 - 174 ya_A2_p3 - 174 ya_A1_p1 - 174 psia_A2_R2 - 174 psia_A1_R2 >= -522
 sep_DA_p3_q1_A2_D1_R1_R2: + 1 t_p3 - 1 t_p1 - 112 ya_A2_p3 - 112 yd_D1_p1 - 112 psia_A2_R1 - 112 psid_D1_R1
   + 124 psid_D1_R2 >= -336
 sep_DA_p3_q1_A2_D1_R2_R1: + 1 t_p3 - 1 t_p1 - 112 ya_A2_p3 - 112 yd_D1_p1 - 112 psia_A2_R2 - 112 psid_D1_R2
   + 124 psid_D1_R1 >= -336
 sep_AD_p3_q1_D1_A1_R1_R2: + 1 t_p3 - 1 t_p1 - 60 yd_D1_p3 - 60 ya_A1_p1 - 60 psid_D1_R1 - 60 psia_A1_R1
   + 228 psia_A1_R2 >= -180
 sep_AD_p3_q1_D1_A1_R2_R1: + 1 t_p3 - 1 t_p1 - 60 yd_D1_p3 - 60 ya_A1_p1 - 60 psid_D1_R2 - 60 psia_A1_R2
   + 228 psia_A1_R1 >= -180
 sep_AD_p3_q1_D1_A2_R1_R2: + 1 t_p3 - 1 t_p1 - 60 yd_D1_p3 - 60 ya_A2_p1 - 60 psid_D1_R1 - 60 psia_A2_R1
   + 228 psia_A2_R2 >= -180
 sep_AD_p3_q1_D1_A2_R2_R1: + 1 t_p3 - 1 t_p1 - 60 yd_D1_p3 - 60 ya_A2_p1 - 60 psid_D1_R2 - 60 psia_A2_R2
   + 228 psia_A2_R1 >= -180
Bounds
 0 <= t_p1 <= 800
 0 <= t_p2 <= 800
 0 <= t_p3 <= 800
Binaries
 ya_A1_p1 ya_A1_p2 ya_A1_p3 psia_A1_R1 psia_A1_R2 ya_A2_p1 ya_A2_p2 ya_A2_p3
 psia_A2_R1 psia_A2_R2 yd_D1_p1 yd_D1_p2 yd_D1_p3 psid_D1_R1 psid_D1_R2
End
