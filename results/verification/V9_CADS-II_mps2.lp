\ Model V9_CADS-II
\ 10 variables, 17 constraints, objective constant 0.0
Minimize
 obj: + 1 t_p1 + 1 t_p2 - 300 yd_D1_p1 - 300 yd_D1_p2 - 300 yd_D2_p1 - 300 yd_D2_p2
   - 300 psid_D1_R1 - 300 psid_D2_R1
Subject To
 count_dep: + 1 yd_D1_p1 + 1 yd_D1_p2 + 1 yd_D2_p1 + 1 yd_D2_p2 = 2
 one_slot_D1: + 1 yd_D1_p1 + 1 yd_D1_p2 = 1
 one_slot_D2: + 1 yd_D2_p1 + 1 yd_D2_p2 = 1
 one_ac_p1: + 1 yd_D1_p1 + 1 yd_D2_p1 = 1
 one_ac_p2: + 1 yd_D1_p2 + 1 yd_D2_p2 = 1
 rwy_D1: + 1 psid_D1_R1 + 1 psid_D1_R2 - 1 yd_D1_p1 - 1 yd_D1_p2 = 0
 rwy_D2: + 1 psid_D2_R1 + 1 psid_D2_R2 - 1 yd_D2_p1 - 1 yd_D2_p2 = 0
 earliest_p1: + 1 t_p1 - 300 yd_D1_p1 - 300 yd_D2_p1 >= 0
 latest_p1: + 1 t_p1 - 800 yd_D1_p1 - 800 yd_D2_p1 <= 0
 earliest_p2: + 1 t_p2 - 300 yd_D1_p2 - 300 yd_D2_p2 >= 0
 latest_p2: + 1 t_p2 - 800 yd_D1_p2 - 800 yd_D2_p2 <= 0
 max_shift_D1: + 1 yd_D1_p1 + 1 yd_D1_p2 = 1
 max_shift_D2: + 1 yd_D2_p1 + 1 yd_D2_p2 = 1
 sep_DD_p2_q1_D1_D2_R1_R2: + 1 t_p2 - 1 t_p1 - 60 yd_D1_p2 - 60 yd_D2_p1 - 60 psid_D1_R1 - 60 psid_D2_R1
   + 228 psid_D2_R2 >= -180
 sep_DD_p2_q1_D1_D2_R2_R1: + 1 t_p2 - 1 t_p1 - 60 yd_D1_p2 - 60 yd_D2_p1 - 60 psid_D1_R2 - 60 psid_D2_R2
   + 228 psid_D2_R1 >= -180
 sep_DD_p2_q1_D2_D1_R1_R2: + 1 t_p2 - 1 t_p1 - 60 yd_D2_p2 - 60 yd_D1_p1 - 60 psid_D2_R1 - 60 psid_D1_R1
   + 228 psid_D1_R2 >= -180
 sep_DD_p2_q1_D2_D1_R2_R1: + 1 t_p2 - 1 t_p1 - 60 yd_D2_p2 - 60 yd_D1_p1 - 60 psid_D2_R2 - 60 psid_D1_R2
   + 228 psid_D1_R1 >= -180
Bounds
 0 <= t_p1 <= 800
 0 <= t_p2 <= 800
Binaries
 yd_D1_p1 yd_D1_p2 psid_D1_R1 psid_D1_R2 yd_D2_p1 yd_D2_p2 psid_D2_R1 psid_D2_R2
End
