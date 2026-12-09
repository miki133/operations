\ Model V5_CADS
\ 10 variables, 18 constraints, objective constant 0.0
Minimize
 obj: + 1 t_p1 + 1 t_p2 - 300 ya_A1_p1 - 300 ya_A1_p2 - 300 ya_A2_p1 - 300 ya_A2_p2
Subject To
 count_arr: + 1 ya_A1_p1 + 1 ya_A1_p2 + 1 ya_A2_p1 + 1 ya_A2_p2 = 2
 one_slot_A1: + 1 ya_A1_p1 + 1 ya_A1_p2 = 1
 one_slot_A2: + 1 ya_A2_p1 + 1 ya_A2_p2 = 1
 one_ac_p1: + 1 ya_A1_p1 + 1 ya_A2_p1 = 1
 one_ac_p2: + 1 ya_A1_p2 + 1 ya_A2_p2 = 1
 rwy_A1: + 1 psia_A1_R1 + 1 psia_A1_R2 - 1 ya_A1_p1 - 1 ya_A1_p2 = 0
 rwy_A2: + 1 psia_A2_R1 + 1 psia_A2_R2 - 1 ya_A2_p1 - 1 ya_A2_p2 = 0
 closed_arr_R2: + 1 psia_A1_R2 + 1 psia_A2_R2 = 0
 earliest_p1: + 1 t_p1 - 300 ya_A1_p1 - 300 ya_A2_p1 >= 0
 latest_p1: + 1 t_p1 - 800 ya_A1_p1 - 800 ya_A2_p1 <= 0
 earliest_p2: + 1 t_p2 - 300 ya_A1_p2 - 300 ya_A2_p2 >= 0
 latest_p2: + 1 t_p2 - 800 ya_A1_p2 - 800 ya_A2_p2 <= 0
 max_shift_A1: + 1 ya_A1_p1 + 1 ya_A1_p2 = 1
 max_shift_A2: + 1 ya_A2_p1 + 1 ya_A2_p2 = 1
 sep_AA_p2_q1_A1_A2_R1_R2: + 1 t_p2 - 1 t_p1 - 69 ya_A1_p2 - 69 ya_A2_p1 - 69 psia_A1_R1 - 69 psia_A2_R1
   + 210 psia_A2_R2 >= -207
 sep_AA_p2_q1_A1_A2_R2_R1: + 1 t_p2 - 1 t_p1 - 69 ya_A1_p2 - 69 ya_A2_p1 - 69 psia_A1_R2 - 69 psia_A2_R2
   + 210 psia_A2_R1 >= -207
 sep_AA_p2_q1_A2_A1_R1_R2: + 1 t_p2 - 1 t_p1 - 174 ya_A2_p2 - 174 ya_A1_p1 - 174 psia_A2_R1 - 174 psia_A1_R1 >= -522
 sep_AA_p2_q1_A2_A1_R2_R1: + 1 t_p2 - 1 t_p1 - 174 ya_A2_p2 - 174 ya_A1_p1 - 174 psia_A2_R2 - 174 psia_A1_R2 >= -522
Bounds
 0 <= t_p1 <= 800
 0 <= t_p2 <= 800
Binaries
 ya_A1_p1 ya_A1_p2 psia_A1_R1 psia_A1_R2 ya_A2_p1 ya_A2_p2 psia_A2_R1 psia_A2_R2
End
