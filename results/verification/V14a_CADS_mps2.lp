\ Model V14a_CADS
\ 21 variables, 127 constraints, objective constant 0.0
Minimize
 obj: + 1 t_p1 + 1 t_p2 + 1 t_p3 - 300 ya_A1_p1 - 300 ya_A1_p2 - 300 ya_A1_p3
   - 300 ya_A2_p1 - 300 ya_A2_p2 - 300 ya_A2_p3 - 300 ya_A3_p1 - 300 ya_A3_p2 - 300 ya_A3_p3
Subject To
 count_arr: + 1 ya_A1_p1 + 1 ya_A1_p2 + 1 ya_A1_p3 + 1 ya_A2_p1 + 1 ya_A2_p2 + 1 ya_A2_p3
   + 1 ya_A3_p1 + 1 ya_A3_p2 + 1 ya_A3_p3 = 3
 one_slot_A1: + 1 ya_A1_p1 + 1 ya_A1_p2 + 1 ya_A1_p3 = 1
 one_slot_A2: + 1 ya_A2_p1 + 1 ya_A2_p2 + 1 ya_A2_p3 = 1
 one_slot_A3: + 1 ya_A3_p1 + 1 ya_A3_p2 + 1 ya_A3_p3 = 1
 one_ac_p1: + 1 ya_A1_p1 + 1 ya_A2_p1 + 1 ya_A3_p1 = 1
 one_ac_p2: + 1 ya_A1_p2 + 1 ya_A2_p2 + 1 ya_A3_p2 = 1
 one_ac_p3: + 1 ya_A1_p3 + 1 ya_A2_p3 + 1 ya_A3_p3 = 1
 rwy_A1: + 1 psia_A1_R1 + 1 psia_A1_R2 + 1 psia_A1_R3 - 1 ya_A1_p1 - 1 ya_A1_p2 - 1 ya_A1_p3 = 0
 rwy_A2: + 1 psia_A2_R1 + 1 psia_A2_R2 + 1 psia_A2_R3 - 1 ya_A2_p1 - 1 ya_A2_p2 - 1 ya_A2_p3 = 0
 rwy_A3: + 1 psia_A3_R1 + 1 psia_A3_R2 + 1 psia_A3_R3 - 1 ya_A3_p1 - 1 ya_A3_p2 - 1 ya_A3_p3 = 0
 earliest_p1: + 1 t_p1 - 300 ya_A1_p1 - 300 ya_A2_p1 - 300 ya_A3_p1 >= 0
 latest_p1: + 1 t_p1 - 800 ya_A1_p1 - 800 ya_A2_p1 - 800 ya_A3_p1 <= 0
 earliest_p2: + 1 t_p2 - 300 ya_A1_p2 - 300 ya_A2_p2 - 300 ya_A3_p2 >= 0
 latest_p2: + 1 t_p2 - 800 ya_A1_p2 - 800 ya_A2_p2 - 800 ya_A3_p2 <= 0
 earliest_p3: + 1 t_p3 - 300 ya_A1_p3 - 300 ya_A2_p3 - 300 ya_A3_p3 >= 0
 latest_p3: + 1 t_p3 - 800 ya_A1_p3 - 800 ya_A2_p3 - 800 ya_A3_p3 <= 0
 max_shift_A1: + 1 ya_A1_p1 + 1 ya_A1_p2 + 1 ya_A1_p3 = 1
 max_shift_A2: + 1 ya_A2_p1 + 1 ya_A2_p2 + 1 ya_A2_p3 = 1
 max_shift_A3: + 1 ya_A3_p1 + 1 ya_A3_p2 + 1 ya_A3_p3 = 1
 sep_AA_p2_q1_A1_A2_R1_R2: + 1 t_p2 - 1 t_p1 - 103 ya_A1_p2 - 103 ya_A2_p1 - 103 psia_A1_R1 - 103 psia_A2_R1
   + 142 psia_A2_R2 >= -309
 sep_AA_p2_q1_A1_A2_R1_R3: + 1 t_p2 - 1 t_p1 - 103 ya_A1_p2 - 103 ya_A2_p1 - 103 psia_A1_R1 - 103 psia_A2_R1
   + 142 psia_A2_R3 >= -309
 sep_AA_p2_q1_A1_A2_R2_R1: + 1 t_p2 - 1 t_p1 - 103 ya_A1_p2 - 103 ya_A2_p1 - 103 psia_A1_R2 - 103 psia_A2_R2
   + 142 psia_A2_R1 >= -309
 sep_AA_p2_q1_A1_A2_R2_R3: + 1 t_p2 - 1 t_p1 - 103 ya_A1_p2 - 103 ya_A2_p1 - 103 psia_A1_R2 - 103 psia_A2_R2
   + 142 psia_A2_R3 >= -309
 sep_AA_p2_q1_A1_A2_R3_R1: + 1 t_p2 - 1 t_p1 - 103 ya_A1_p2 - 103 ya_A2_p1 - 103 psia_A1_R3 - 103 psia_A2_R3
   + 142 psia_A2_R1 >= -309
 sep_AA_p2_q1_A1_A2_R3_R2: + 1 t_p2 - 1 t_p1 - 103 ya_A1_p2 - 103 ya_A2_p1 - 103 psia_A1_R3 - 103 psia_A2_R3
   + 142 psia_A2_R2 >= -309
 sep_AA_p2_q1_A1_A3_R1_R2: + 1 t_p2 - 1 t_p1 - 103 ya_A1_p2 - 103 ya_A3_p1 - 103 psia_A1_R1 - 103 psia_A3_R1
   + 142 psia_A3_R2 >= -309
 sep_AA_p2_q1_A1_A3_R1_R3: + 1 t_p2 - 1 t_p1 - 103 ya_A1_p2 - 103 ya_A3_p1 - 103 psia_A1_R1 - 103 psia_A3_R1
   + 142 psia_A3_R3 >= -309
 sep_AA_p2_q1_A1_A3_R2_R1: + 1 t_p2 - 1 t_p1 - 103 ya_A1_p2 - 103 ya_A3_p1 - 103 psia_A1_R2 - 103 psia_A3_R2
   + 142 psia_A3_R1 >= -309
 sep_AA_p2_q1_A1_A3_R2_R3: + 1 t_p2 - 1 t_p1 - 103 ya_A1_p2 - 103 ya_A3_p1 - 103 psia_A1_R2 - 103 psia_A3_R2
   + 142 psia_A3_R3 >= -309
 sep_AA_p2_q1_A1_A3_R3_R1: + 1 t_p2 - 1 t_p1 - 103 ya_A1_p2 - 103 ya_A3_p1 - 103 psia_A1_R3 - 103 psia_A3_R3
   + 142 psia_A3_R1 >= -309
 sep_AA_p2_q1_A1_A3_R3_R2: + 1 t_p2 - 1 t_p1 - 103 ya_A1_p2 - 103 ya_A3_p1 - 103 psia_A1_R3 - 103 psia_A3_R3
   + 142 psia_A3_R2 >= -309
 sep_AA_p2_q1_A2_A1_R1_R2: + 1 t_p2 - 1 t_p1 - 103 ya_A2_p2 - 103 ya_A1_p1 - 103 psia_A2_R1 - 103 psia_A1_R1
   + 142 psia_A1_R2 >= -309
 sep_AA_p2_q1_A2_A1_R1_R3: + 1 t_p2 - 1 t_p1 - 103 ya_A2_p2 - 103 ya_A1_p1 - 103 psia_A2_R1 - 103 psia_A1_R1
   + 142 psia_A1_R3 >= -309
 sep_AA_p2_q1_A2_A1_R2_R1: + 1 t_p2 - 1 t_p1 - 103 ya_A2_p2 - 103 ya_A1_p1 - 103 psia_A2_R2 - 103 psia_A1_R2
   + 142 psia_A1_R1 >= -309
 sep_AA_p2_q1_A2_A1_R2_R3: + 1 t_p2 - 1 t_p1 - 103 ya_A2_p2 - 103 ya_A1_p1 - 103 psia_A2_R2 - 103 psia_A1_R2
   + 142 psia_A1_R3 >= -309
 sep_AA_p2_q1_A2_A1_R3_R1: + 1 t_p2 - 1 t_p1 - 103 ya_A2_p2 - 103 ya_A1_p1 - 103 psia_A2_R3 - 103 psia_A1_R3
   + 142 psia_A1_R1 >= -309
 sep_AA_p2_q1_A2_A1_R3_R2: + 1 t_p2 - 1 t_p1 - 103 ya_A2_p2 - 103 ya_A1_p1 - 103 psia_A2_R3 - 103 psia_A1_R3
   + 142 psia_A1_R2 >= -309
 sep_AA_p2_q1_A2_A3_R1_R2: + 1 t_p2 - 1 t_p1 - 103 ya_A2_p2 - 103 ya_A3_p1 - 103 psia_A2_R1 - 103 psia_A3_R1
   + 142 psia_A3_R2 >= -309
 sep_AA_p2_q1_A2_A3_R1_R3: + 1 t_p2 - 1 t_p1 - 103 ya_A2_p2 - 103 ya_A3_p1 - 103 psia_A2_R1 - 103 psia_A3_R1
   + 142 psia_A3_R3 >= -309
 sep_AA_p2_q1_A2_A3_R2_R1: + 1 t_p2 - 1 t_p1 - 103 ya_A2_p2 - 103 ya_A3_p1 - 103 psia_A2_R2 - 103 psia_A3_R2
   + 142 psia_A3_R1 >= -309
 sep_AA_p2_q1_A2_A3_R2_R3: + 1 t_p2 - 1 t_p1 - 103 ya_A2_p2 - 103 ya_A3_p1 - 103 psia_A2_R2 - 103 psia_A3_R2
   + 142 psia_A3_R3 >= -309
 sep_AA_p2_q1_A2_A3_R3_R1: + 1 t_p2 - 1 t_p1 - 103 ya_A2_p2 - 103 ya_A3_p1 - 103 psia_A2_R3 - 103 psia_A3_R3
   + 142 psia_A3_R1 >= -309
 sep_AA_p2_q1_A2_A3_R3_R2: + 1 t_p2 - 1 t_p1 - 103 ya_A2_p2 - 103 ya_A3_p1 - 103 psia_A2_R3 - 103 psia_A3_R3
   + 142 psia_A3_R2 >= -309
 sep_AA_p2_q1_A3_A1_R1_R2: + 1 t_p2 - 1 t_p1 - 103 ya_A3_p2 - 103 ya_A1_p1 - 103 psia_A3_R1 - 103 psia_A1_R1
   + 142 psia_A1_R2 >= -309
 sep_AA_p2_q1_A3_A1_R1_R3: + 1 t_p2 - 1 t_p1 - 103 ya_A3_p2 - 103 ya_A1_p1 - 103 psia_A3_R1 - 103 psia_A1_R1
   + 142 psia_A1_R3 >= -309
 sep_AA_p2_q1_A3_A1_R2_R1: + 1 t_p2 - 1 t_p1 - 103 ya_A3_p2 - 103 ya_A1_p1 - 103 psia_A3_R2 - 103 psia_A1_R2
   + 142 psia_A1_R1 >= -309
 sep_AA_p2_q1_A3_A1_R2_R3: + 1 t_p2 - 1 t_p1 - 103 ya_A3_p2 - 103 ya_A1_p1 - 103 psia_A3_R2 - 103 psia_A1_R2
   + 142 psia_A1_R3 >= -309
 sep_AA_p2_q1_A3_A1_R3_R1: + 1 t_p2 - 1 t_p1 - 103 ya_A3_p2 - 103 ya_A1_p1 - 103 psia_A3_R3 - 103 psia_A1_R3
   + 142 psia_A1_R1 >= -309
 sep_AA_p2_q1_A3_A1_R3_R2: + 1 t_p2 - 1 t_p1 - 103 ya_A3_p2 - 103 ya_A1_p1 - 103 psia_A3_R3 - 103 psia_A1_R3
   + 142 psia_A1_R2 >= -309
 sep_AA_p2_q1_A3_A2_R1_R2: + 1 t_p2 - 1 t_p1 - 103 ya_A3_p2 - 103 ya_A2_p1 - 103 psia_A3_R1 - 103 psia_A2_R1
   + 142 psia_A2_R2 >= -309
 sep_AA_p2_q1_A3_A2_R1_R3: + 1 t_p2 - 1 t_p1 - 103 ya_A3_p2 - 103 ya_A2_p1 - 103 psia_A3_R1 - 103 psia_A2_R1
   + 142 psia_A2_R3 >= -309
 sep_AA_p2_q1_A3_A2_R2_R1: + 1 t_p2 - 1 t_p1 - 103 ya_A3_p2 - 103 ya_A2_p1 - 103 psia_A3_R2 - 103 psia_A2_R2
   + 142 psia_A2_R1 >= -309
 sep_AA_p2_q1_A3_A2_R2_R3: + 1 t_p2 - 1 t_p1 - 103 ya_A3_p2 - 103 ya_A2_p1 - 103 psia_A3_R2 - 103 psia_A2_R2
   + 142 psia_A2_R3 >= -309
 sep_AA_p2_q1_A3_A2_R3_R1: + 1 t_p2 - 1 t_p1 - 103 ya_A3_p2 - 103 ya_A2_p1 - 103 psia_A3_R3 - 103 psia_A2_R3
   + 142 psia_A2_R1 >= -309
 sep_AA_p2_q1_A3_A2_R3_R2: + 1 t_p2 - 1 t_p1 - 103 ya_A3_p2 - 103 ya_A2_p1 - 103 psia_A3_R3 - 103 psia_A2_R3
   + 142 psia_A2_R2 >= -309
 sep_AA_p3_q2_A1_A2_R1_R2: + 1 t_p3 - 1 t_p2 - 103 ya_A1_p3 - 103 ya_A2_p2 - 103 psia_A1_R1 - 103 psia_A2_R1
   + 142 psia_A2_R2 >= -309
 sep_AA_p3_q2_A1_A2_R1_R3: + 1 t_p3 - 1 t_p2 - 103 ya_A1_p3 - 103 ya_A2_p2 - 103 psia_A1_R1 - 103 psia_A2_R1
   + 142 psia_A2_R3 >= -309
 sep_AA_p3_q2_A1_A2_R2_R1: + 1 t_p3 - 1 t_p2 - 103 ya_A1_p3 - 103 ya_A2_p2 - 103 psia_A1_R2 - 103 psia_A2_R2
   + 142 psia_A2_R1 >= -309
 sep_AA_p3_q2_A1_A2_R2_R3: + 1 t_p3 - 1 t_p2 - 103 ya_A1_p3 - 103 ya_A2_p2 - 103 psia_A1_R2 - 103 psia_A2_R2
   + 142 psia_A2_R3 >= -309
 sep_AA_p3_q2_A1_A2_R3_R1: + 1 t_p3 - 1 t_p2 - 103 ya_A1_p3 - 103 ya_A2_p2 - 103 psia_A1_R3 - 103 psia_A2_R3
   + 142 psia_A2_R1 >= -309
 sep_AA_p3_q2_A1_A2_R3_R2: + 1 t_p3 - 1 t_p2 - 103 ya_A1_p3 - 103 ya_A2_p2 - 103 psia_A1_R3 - 103 psia_A2_R3
   + 142 psia_A2_R2 >= -309
 sep_AA_p3_q2_A1_A3_R1_R2: + 1 t_p3 - 1 t_p2 - 103 ya_A1_p3 - 103 ya_A3_p2 - 103 psia_A1_R1 - 103 psia_A3_R1
   + 142 psia_A3_R2 >= -309
 sep_AA_p3_q2_A1_A3_R1_R3: + 1 t_p3 - 1 t_p2 - 103 ya_A1_p3 - 103 ya_A3_p2 - 103 psia_A1_R1 - 103 psia_A3_R1
   + 142 psia_A3_R3 >= -309
 sep_AA_p3_q2_A1_A3_R2_R1: + 1 t_p3 - 1 t_p2 - 103 ya_A1_p3 - 103 ya_A3_p2 - 103 psia_A1_R2 - 103 psia_A3_R2
   + 142 psia_A3_R1 >= -309
 sep_AA_p3_q2_A1_A3_R2_R3: + 1 t_p3 - 1 t_p2 - 103 ya_A1_p3 - 103 ya_A3_p2 - 103 psia_A1_R2 - 103 psia_A3_R2
   + 142 psia_A3_R3 >= -309
 sep_AA_p3_q2_A1_A3_R3_R1: + 1 t_p3 - 1 t_p2 - 103 ya_A1_p3 - 103 ya_A3_p2 - 103 psia_A1_R3 - 103 psia_A3_R3
   + 142 psia_A3_R1 >= -309
 sep_AA_p3_q2_A1_A3_R3_R2: + 1 t_p3 - 1 t_p2 - 103 ya_A1_p3 - 103 ya_A3_p2 - 103 psia_A1_R3 - 103 psia_A3_R3
   + 142 psia_A3_R2 >= -309
 sep_AA_p3_q2_A2_A1_R1_R2: + 1 t_p3 - 1 t_p2 - 103 ya_A2_p3 - 103 ya_A1_p2 - 103 psia_A2_R1 - 103 psia_A1_R1
   + 142 psia_A1_R2 >= -309
 sep_AA_p3_q2_A2_A1_R1_R3: + 1 t_p3 - 1 t_p2 - 103 ya_A2_p3 - 103 ya_A1_p2 - 103 psia_A2_R1 - 103 psia_A1_R1
   + 142 psia_A1_R3 >= -309
 sep_AA_p3_q2_A2_A1_R2_R1: + 1 t_p3 - 1 t_p2 - 103 ya_A2_p3 - 103 ya_A1_p2 - 103 psia_A2_R2 - 103 psia_A1_R2
   + 142 psia_A1_R1 >= -309
 sep_AA_p3_q2_A2_A1_R2_R3: + 1 t_p3 - 1 t_p2 - 103 ya_A2_p3 - 103 ya_A1_p2 - 103 psia_A2_R2 - 103 psia_A1_R2
   + 142 psia_A1_R3 >= -309
 sep_AA_p3_q2_A2_A1_R3_R1: + 1 t_p3 - 1 t_p2 - 103 ya_A2_p3 - 103 ya_A1_p2 - 103 psia_A2_R3 - 103 psia_A1_R3
   + 142 psia_A1_R1 >= -309
 sep_AA_p3_q2_A2_A1_R3_R2: + 1 t_p3 - 1 t_p2 - 103 ya_A2_p3 - 103 ya_A1_p2 - 103 psia_A2_R3 - 103 psia_A1_R3
   + 142 psia_A1_R2 >= -309
 sep_AA_p3_q2_A2_A3_R1_R2: + 1 t_p3 - 1 t_p2 - 103 ya_A2_p3 - 103 ya_A3_p2 - 103 psia_A2_R1 - 103 psia_A3_R1
   + 142 psia_A3_R2 >= -309
 sep_AA_p3_q2_A2_A3_R1_R3: + 1 t_p3 - 1 t_p2 - 103 ya_A2_p3 - 103 ya_A3_p2 - 103 psia_A2_R1 - 103 psia_A3_R1
   + 142 psia_A3_R3 >= -309
 sep_AA_p3_q2_A2_A3_R2_R1: + 1 t_p3 - 1 t_p2 - 103 ya_A2_p3 - 103 ya_A3_p2 - 103 psia_A2_R2 - 103 psia_A3_R2
   + 142 psia_A3_R1 >= -309
 sep_AA_p3_q2_A2_A3_R2_R3: + 1 t_p3 - 1 t_p2 - 103 ya_A2_p3 - 103 ya_A3_p2 - 103 psia_A2_R2 - 103 psia_A3_R2
   + 142 psia_A3_R3 >= -309
 sep_AA_p3_q2_A2_A3_R3_R1: + 1 t_p3 - 1 t_p2 - 103 ya_A2_p3 - 103 ya_A3_p2 - 103 psia_A2_R3 - 103 psia_A3_R3
   + 142 psia_A3_R1 >= -309
 sep_AA_p3_q2_A2_A3_R3_R2: + 1 t_p3 - 1 t_p2 - 103 ya_A2_p3 - 103 ya_A3_p2 - 103 psia_A2_R3 - 103 psia_A3_R3
   + 142 psia_A3_R2 >= -309
 sep_AA_p3_q2_A3_A1_R1_R2: + 1 t_p3 - 1 t_p2 - 103 ya_A3_p3 - 103 ya_A1_p2 - 103 psia_A3_R1 - 103 psia_A1_R1
   + 142 psia_A1_R2 >= -309
 sep_AA_p3_q2_A3_A1_R1_R3: + 1 t_p3 - 1 t_p2 - 103 ya_A3_p3 - 103 ya_A1_p2 - 103 psia_A3_R1 - 103 psia_A1_R1
   + 142 psia_A1_R3 >= -309
 sep_AA_p3_q2_A3_A1_R2_R1: + 1 t_p3 - 1 t_p2 - 103 ya_A3_p3 - 103 ya_A1_p2 - 103 psia_A3_R2 - 103 psia_A1_R2
   + 142 psia_A1_R1 >= -309
 sep_AA_p3_q2_A3_A1_R2_R3: + 1 t_p3 - 1 t_p2 - 103 ya_A3_p3 - 103 ya_A1_p2 - 103 psia_A3_R2 - 103 psia_A1_R2
   + 142 psia_A1_R3 >= -309
 sep_AA_p3_q2_A3_A1_R3_R1: + 1 t_p3 - 1 t_p2 - 103 ya_A3_p3 - 103 ya_A1_p2 - 103 psia_A3_R3 - 103 psia_A1_R3
   + 142 psia_A1_R1 >= -309
 sep_AA_p3_q2_A3_A1_R3_R2: + 1 t_p3 - 1 t_p2 - 103 ya_A3_p3 - 103 ya_A1_p2 - 103 psia_A3_R3 - 103 psia_A1_R3
   + 142 psia_A1_R2 >= -309
 sep_AA_p3_q2_A3_A2_R1_R2: + 1 t_p3 - 1 t_p2 - 103 ya_A3_p3 - 103 ya_A2_p2 - 103 psia_A3_R1 - 103 psia_A2_R1
   + 142 psia_A2_R2 >= -309
 sep_AA_p3_q2_A3_A2_R1_R3: + 1 t_p3 - 1 t_p2 - 103 ya_A3_p3 - 103 ya_A2_p2 - 103 psia_A3_R1 - 103 psia_A2_R1
   + 142 psia_A2_R3 >= -309
 sep_AA_p3_q2_A3_A2_R2_R1: + 1 t_p3 - 1 t_p2 - 103 ya_A3_p3 - 103 ya_A2_p2 - 103 psia_A3_R2 - 103 psia_A2_R2
   + 142 psia_A2_R1 >= -309
 sep_AA_p3_q2_A3_A2_R2_R3: + 1 t_p3 - 1 t_p2 - 103 ya_A3_p3 - 103 ya_A2_p2 - 103 psia_A3_R2 - 103 psia_A2_R2
   + 142 psia_A2_R3 >= -309
 sep_AA_p3_q2_A3_A2_R3_R1: + 1 t_p3 - 1 t_p2 - 103 ya_A3_p3 - 103 ya_A2_p2 - 103 psia_A3_R3 - 103 psia_A2_R3
   + 142 psia_A2_R1 >= -309
 sep_AA_p3_q2_A3_A2_R3_R2: + 1 t_p3 - 1 t_p2 - 103 ya_A3_p3 - 103 ya_A2_p2 - 103 psia_A3_R3 - 103 psia_A2_R3
   + 142 psia_A2_R2 >= -309
 sep_AA_p3_q1_A1_A2_R1_R2: + 1 t_p3 - 1 t_p1 - 103 ya_A1_p3 - 103 ya_A2_p1 - 103 psia_A1_R1 - 103 psia_A2_R1
   + 142 psia_A2_R2 >= -309
 sep_AA_p3_q1_A1_A2_R1_R3: + 1 t_p3 - 1 t_p1 - 103 ya_A1_p3 - 103 ya_A2_p1 - 103 psia_A1_R1 - 103 psia_A2_R1
   + 142 psia_A2_R3 >= -309
 sep_AA_p3_q1_A1_A2_R2_R1: + 1 t_p3 - 1 t_p1 - 103 ya_A1_p3 - 103 ya_A2_p1 - 103 psia_A1_R2 - 103 psia_A2_R2
   + 142 psia_A2_R1 >= -309
 sep_AA_p3_q1_A1_A2_R2_R3: + 1 t_p3 - 1 t_p1 - 103 ya_A1_p3 - 103 ya_A2_p1 - 103 psia_A1_R2 - 103 psia_A2_R2
   + 142 psia_A2_R3 >= -309
 sep_AA_p3_q1_A1_A2_R3_R1: + 1 t_p3 - 1 t_p1 - 103 ya_A1_p3 - 103 ya_A2_p1 - 103 psia_A1_R3 - 103 psia_A2_R3
   + 142 psia_A2_R1 >= -309
 sep_AA_p3_q1_A1_A2_R3_R2: + 1 t_p3 - 1 t_p1 - 103 ya_A1_p3 - 103 ya_A2_p1 - 103 psia_A1_R3 - 103 psia_A2_R3
   + 142 psia_A2_R2 >= -309
 sep_AA_p3_q1_A1_A3_R1_R2: + 1 t_p3 - 1 t_p1 - 103 ya_A1_p3 - 103 ya_A3_p1 - 103 psia_A1_R1 - 103 psia_A3_R1
   + 142 psia_A3_R2 >= -309
 sep_AA_p3_q1_A1_A3_R1_R3: + 1 t_p3 - 1 t_p1 - 103 ya_A1_p3 - 103 ya_A3_p1 - 103 psia_A1_R1 - 103 psia_A3_R1
   + 142 psia_A3_R3 >= -309
 sep_AA_p3_q1_A1_A3_R2_R1: + 1 t_p3 - 1 t_p1 - 103 ya_A1_p3 - 103 ya_A3_p1 - 103 psia_A1_R2 - 103 psia_A3_R2
   + 142 psia_A3_R1 >= -309
 sep_AA_p3_q1_A1_A3_R2_R3: + 1 t_p3 - 1 t_p1 - 103 ya_A1_p3 - 103 ya_A3_p1 - 103 psia_A1_R2 - 103 psia_A3_R2
   + 142 psia_A3_R3 >= -309
 sep_AA_p3_q1_A1_A3_R3_R1: + 1 t_p3 - 1 t_p1 - 103 ya_A1_p3 - 103 ya_A3_p1 - 103 psia_A1_R3 - 103 psia_A3_R3
   + 142 psia_A3_R1 >= -309
 sep_AA_p3_q1_A1_A3_R3_R2: + 1 t_p3 - 1 t_p1 - 103 ya_A1_p3 - 103 ya_A3_p1 - 103 psia_A1_R3 - 103 psia_A3_R3
   + 142 psia_A3_R2 >= -309
 sep_AA_p3_q1_A2_A1_R1_R2: + 1 t_p3 - 1 t_p1 - 103 ya_A2_p3 - 103 ya_A1_p1 - 103 psia_A2_R1 - 103 psia_A1_R1
   + 142 psia_A1_R2 >= -309
 sep_AA_p3_q1_A2_A1_R1_R3: + 1 t_p3 - 1 t_p1 - 103 ya_A2_p3 - 103 ya_A1_p1 - 103 psia_A2_R1 - 103 psia_A1_R1
   + 142 psia_A1_R3 >= -309
 sep_AA_p3_q1_A2_A1_R2_R1: + 1 t_p3 - 1 t_p1 - 103 ya_A2_p3 - 103 ya_A1_p1 - 103 psia_A2_R2 - 103 psia_A1_R2
   + 142 psia_A1_R1 >= -309
 sep_AA_p3_q1_A2_A1_R2_R3: + 1 t_p3 - 1 t_p1 - 103 ya_A2_p3 - 103 ya_A1_p1 - 103 psia_A2_R2 - 103 psia_A1_R2
   + 142 psia_A1_R3 >= -309
 sep_AA_p3_q1_A2_A1_R3_R1: + 1 t_p3 - 1 t_p1 - 103 ya_A2_p3 - 103 ya_A1_p1 - 103 psia_A2_R3 - 103 psia_A1_R3
   + 142 psia_A1_R1 >= -309
 sep_AA_p3_q1_A2_A1_R3_R2: + 1 t_p3 - 1 t_p1 - 103 ya_A2_p3 - 103 ya_A1_p1 - 103 psia_A2_R3 - 103 psia_A1_R3
   + 142 psia_A1_R2 >= -309
 sep_AA_p3_q1_A2_A3_R1_R2: + 1 t_p3 - 1 t_p1 - 103 ya_A2_p3 - 103 ya_A3_p1 - 103 psia_A2_R1 - 103 psia_A3_R1
   + 142 psia_A3_R2 >= -309
 sep_AA_p3_q1_A2_A3_R1_R3: + 1 t_p3 - 1 t_p1 - 103 ya_A2_p3 - 103 ya_A3_p1 - 103 psia_A2_R1 - 103 psia_A3_R1
   + 142 psia_A3_R3 >= -309
 sep_AA_p3_q1_A2_A3_R2_R1: + 1 t_p3 - 1 t_p1 - 103 ya_A2_p3 - 103 ya_A3_p1 - 103 psia_A2_R2 - 103 psia_A3_R2
   + 142 psia_A3_R1 >= -309
 sep_AA_p3_q1_A2_A3_R2_R3: + 1 t_p3 - 1 t_p1 - 103 ya_A2_p3 - 103 ya_A3_p1 - 103 psia_A2_R2 - 103 psia_A3_R2
   + 142 psia_A3_R3 >= -309
 sep_AA_p3_q1_A2_A3_R3_R1: + 1 t_p3 - 1 t_p1 - 103 ya_A2_p3 - 103 ya_A3_p1 - 103 psia_A2_R3 - 103 psia_A3_R3
   + 142 psia_A3_R1 >= -309
 sep_AA_p3_q1_A2_A3_R3_R2: + 1 t_p3 - 1 t_p1 - 103 ya_A2_p3 - 103 ya_A3_p1 - 103 psia_A2_R3 - 103 psia_A3_R3
   + 142 psia_A3_R2 >= -309
 sep_AA_p3_q1_A3_A1_R1_R2: + 1 t_p3 - 1 t_p1 - 103 ya_A3_p3 - 103 ya_A1_p1 - 103 psia_A3_R1 - 103 psia_A1_R1
   + 142 psia_A1_R2 >= -309
 sep_AA_p3_q1_A3_A1_R1_R3: + 1 t_p3 - 1 t_p1 - 103 ya_A3_p3 - 103 ya_A1_p1 - 103 psia_A3_R1 - 103 psia_A1_R1
   + 142 psia_A1_R3 >= -309
 sep_AA_p3_q1_A3_A1_R2_R1: + 1 t_p3 - 1 t_p1 - 103 ya_A3_p3 - 103 ya_A1_p1 - 103 psia_A3_R2 - 103 psia_A1_R2
   + 142 psia_A1_R1 >= -309
 sep_AA_p3_q1_A3_A1_R2_R3: + 1 t_p3 - 1 t_p1 - 103 ya_A3_p3 - 103 ya_A1_p1 - 103 psia_A3_R2 - 103 psia_A1_R2
   + 142 psia_A1_R3 >= -309
 sep_AA_p3_q1_A3_A1_R3_R1: + 1 t_p3 - 1 t_p1 - 103 ya_A3_p3 - 103 ya_A1_p1 - 103 psia_A3_R3 - 103 psia_A1_R3
   + 142 psia_A1_R1 >= -309
 sep_AA_p3_q1_A3_A1_R3_R2: + 1 t_p3 - 1 t_p1 - 103 ya_A3_p3 - 103 ya_A1_p1 - 103 psia_A3_R3 - 103 psia_A1_R3
   + 142 psia_A1_R2 >= -309
 sep_AA_p3_q1_A3_A2_R1_R2: + 1 t_p3 - 1 t_p1 - 103 ya_A3_p3 - 103 ya_A2_p1 - 103 psia_A3_R1 - 103 psia_A2_R1
   + 142 psia_A2_R2 >= -309
 sep_AA_p3_q1_A3_A2_R1_R3: + 1 t_p3 - 1 t_p1 - 103 ya_A3_p3 - 103 ya_A2_p1 - 103 psia_A3_R1 - 103 psia_A2_R1
   + 142 psia_A2_R3 >= -309
 sep_AA_p3_q1_A3_A2_R2_R1: + 1 t_p3 - 1 t_p1 - 103 ya_A3_p3 - 103 ya_A2_p1 - 103 psia_A3_R2 - 103 psia_A2_R2
   + 142 psia_A2_R1 >= -309
 sep_AA_p3_q1_A3_A2_R2_R3: + 1 t_p3 - 1 t_p1 - 103 ya_A3_p3 - 103 ya_A2_p1 - 103 psia_A3_R2 - 103 psia_A2_R2
   + 142 psia_A2_R3 >= -309
 sep_AA_p3_q1_A3_A2_R3_R1: + 1 t_p3 - 1 t_p1 - 103 ya_A3_p3 - 103 ya_A2_p1 - 103 psia_A3_R3 - 103 psia_A2_R3
   + 142 psia_A2_R1 >= -309
 sep_AA_p3_q1_A3_A2_R3_R2: + 1 t_p3 - 1 t_p1 - 103 ya_A3_p3 - 103 ya_A2_p1 - 103 psia_A3_R3 - 103 psia_A2_R3
   + 142 psia_A2_R2 >= -309
Bounds
 0 <= t_p1 <= 800
 0 <= t_p2 <= 800
 0 <= t_p3 <= 800
Binaries
 ya_A1_p1 ya_A1_p2 ya_A1_p3 psia_A1_R1 psia_A1_R2 psia_A1_R3 ya_A2_p1 ya_A2_p2
 ya_A2_p3 psia_A2_R1 psia_A2_R2 psia_A2_R3 ya_A3_p1 ya_A3_p2 ya_A3_p3 psia_A3_R1
 psia_A3_R2 psia_A3_R3
End
