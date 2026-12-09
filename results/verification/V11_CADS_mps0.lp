\ Model V11_CADS
\ 8 variables, 15 constraints, objective constant 0.0
Minimize
 obj: + 1 t_p1 + 1 t_p2 - 300 ya_A1_p1 - 300 ya_A1_p2 - 300 yd_D1_p1 - 300 yd_D1_p2
Subject To
 count_arr: + 1 ya_A1_p1 + 1 ya_A1_p2 = 1
 count_dep: + 1 yd_D1_p1 + 1 yd_D1_p2 = 1
 one_slot_A1: + 1 ya_A1_p1 + 1 ya_A1_p2 = 1
 one_slot_D1: + 1 yd_D1_p1 + 1 yd_D1_p2 = 1
 one_ac_p1: + 1 ya_A1_p1 + 1 yd_D1_p1 = 1
 one_ac_p2: + 1 ya_A1_p2 + 1 yd_D1_p2 = 1
 rwy_A1: + 1 psia_A1_R1 - 1 ya_A1_p1 - 1 ya_A1_p2 = 0
 rwy_D1: + 1 psid_D1_R1 - 1 yd_D1_p1 - 1 yd_D1_p2 = 0
 earliest_p1: + 1 t_p1 - 300 ya_A1_p1 - 300 yd_D1_p1 >= 0
 latest_p1: + 1 t_p1 - 800 ya_A1_p1 - 800 yd_D1_p1 <= 0
 earliest_p2: + 1 t_p2 - 300 ya_A1_p2 - 300 yd_D1_p2 >= 0
 latest_p2: + 1 t_p2 - 800 ya_A1_p2 - 800 yd_D1_p2 <= 0
 max_shift_A1: + 1 ya_A1_p1 = 1
 max_shift_D1: + 1 yd_D1_p2 = 1
 sep_AD_p2_q1_D1_A1: + 1 t_p2 - 1 t_p1 - 60 yd_D1_p2 - 60 ya_A1_p1 >= -60
Bounds
 0 <= t_p1 <= 800
 0 <= t_p2 <= 800
Binaries
 ya_A1_p1 ya_A1_p2 psia_A1_R1 yd_D1_p1 yd_D1_p2 psid_D1_R1
End
