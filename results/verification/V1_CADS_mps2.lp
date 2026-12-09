\ Model V1_CADS
\ 8 variables, 15 constraints, objective constant 0.0
Minimize
 obj: + 1 t_p1 + 1 t_p2 - 300 ya_A1_p1 - 300 ya_A1_p2 - 600 ya_A2_p1 - 600 ya_A2_p2
Subject To
 count_arr: + 1 ya_A1_p1 + 1 ya_A1_p2 + 1 ya_A2_p1 + 1 ya_A2_p2 = 2
 one_slot_A1: + 1 ya_A1_p1 + 1 ya_A1_p2 = 1
 one_slot_A2: + 1 ya_A2_p1 + 1 ya_A2_p2 = 1
 one_ac_p1: + 1 ya_A1_p1 + 1 ya_A2_p1 = 1
 one_ac_p2: + 1 ya_A1_p2 + 1 ya_A2_p2 = 1
 rwy_A1: + 1 psia_A1_R1 - 1 ya_A1_p1 - 1 ya_A1_p2 = 0
 rwy_A2: + 1 psia_A2_R1 - 1 ya_A2_p1 - 1 ya_A2_p2 = 0
 earliest_p1: + 1 t_p1 - 300 ya_A1_p1 - 600 ya_A2_p1 >= 0
 latest_p1: + 1 t_p1 - 800 ya_A1_p1 - 1100 ya_A2_p1 <= 0
 earliest_p2: + 1 t_p2 - 300 ya_A1_p2 - 600 ya_A2_p2 >= 0
 latest_p2: + 1 t_p2 - 800 ya_A1_p2 - 1100 ya_A2_p2 <= 0
 max_shift_A1: + 1 ya_A1_p1 + 1 ya_A1_p2 = 1
 max_shift_A2: + 1 ya_A2_p1 + 1 ya_A2_p2 = 1
 sep_AA_p2_q1_A1_A2: + 1 t_p2 - 1 t_p1 - 101 ya_A1_p2 - 101 ya_A2_p1 >= -101
 sep_AA_p2_q1_A2_A1: + 1 t_p2 - 1 t_p1 - 101 ya_A2_p2 - 101 ya_A1_p1 >= -101
Bounds
 0 <= t_p1 <= 1100
 0 <= t_p2 <= 1100
Binaries
 ya_A1_p1 ya_A1_p2 psia_A1_R1 ya_A2_p1 ya_A2_p2 psia_A2_R1
End
