import Lower
namespace DSPLower
open Q15Upper
set_option maxRecDepth 20000
set_option maxHeartbeats 2000000
-- Zero-based positions in the public banks. Every gate is replayed here.

def CPBench_0 : Entry := ⟨[3, 5, 7, 9, 15, 35, 45, 49, 107, 127], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨15,1,1,.second,.plus,4⟩,⟨35,1,3,.first,.reverseMinus,5⟩,⟨45,3,3,.second,.plus,4⟩,⟨49,1,3,.second,.reverseMinus,4⟩,⟨107,5,7,.second,.plus,4⟩,⟨127,1,1,.second,.plus,7⟩]⟩
theorem CPBench_0_min : optimal CPBench_0 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_2 : Entry := ⟨[13, 223, 897, 2017], [⟨7,1,1,.second,.plus,3⟩,⟨13,1,7,.second,.plus,1⟩,⟨223,1,7,.second,.plus,5⟩,⟨897,1,7,.second,.reverseMinus,7⟩,⟨2017,223,897,.second,.reverseMinus,1⟩]⟩
theorem CPBench_2_min : optimal CPBench_2 :=
  checker_spec _ (.cut []) (by decide +kernel)
def CPBench_3 : Entry := ⟨[3, 7, 9, 21, 27, 43, 69, 97, 261], [⟨3,1,1,.second,.plus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨21,3,3,.second,.plus,3⟩,⟨27,1,7,.second,.plus,2⟩,⟨43,1,21,.second,.reverseMinus,1⟩,⟨69,3,9,.second,.plus,3⟩,⟨97,1,3,.second,.reverseMinus,5⟩,⟨261,3,69,.first,.reverseMinus,6⟩]⟩
theorem CPBench_3_min : optimal CPBench_3 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_4 : Entry := ⟨[5, 9, 13, 19, 23, 27, 97, 119, 1151], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨13,1,5,.first,.reverseMinus,3⟩,⟨19,1,5,.second,.plus,2⟩,⟨23,1,9,.first,.plus,5⟩,⟨27,1,5,.first,.plus,5⟩,⟨97,5,23,.second,.reverseMinus,2⟩,⟨119,1,9,.first,.plus,7⟩,⟨1151,1,9,.second,.plus,7⟩]⟩
theorem CPBench_4_min : optimal CPBench_4 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_5 : Entry := ⟨[3, 5, 11, 15, 25, 33, 121, 177], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨11,1,3,.second,.plus,2⟩,⟨15,1,1,.second,.plus,4⟩,⟨25,1,3,.second,.reverseMinus,3⟩,⟨33,1,1,.second,.reverseMinus,5⟩,⟨121,1,15,.second,.reverseMinus,3⟩,⟨177,1,11,.second,.reverseMinus,4⟩]⟩
theorem CPBench_5_min : optimal CPBench_5 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_6 : Entry := ⟨[3, 5, 11, 15, 25, 39, 121, 133, 1023], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨11,1,3,.second,.plus,2⟩,⟨15,1,1,.second,.plus,4⟩,⟨25,1,3,.second,.reverseMinus,3⟩,⟨39,1,5,.second,.plus,3⟩,⟨121,1,15,.second,.reverseMinus,3⟩,⟨133,1,5,.first,.reverseMinus,7⟩,⟨1023,1,1,.second,.plus,10⟩]⟩
theorem CPBench_6_min : optimal CPBench_6 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_8 : Entry := ⟨[5, 117, 195], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨13,1,5,.first,.reverseMinus,3⟩,⟨117,13,13,.second,.reverseMinus,3⟩,⟨195,13,13,.second,.plus,4⟩]⟩
theorem CPBench_8_min : optimal CPBench_8 :=
  checker_spec _ (.cut [5]) (by decide +kernel)
def CPBench_9 : Entry := ⟨[13, 43, 215], [⟨7,1,1,.second,.plus,3⟩,⟨13,1,7,.second,.plus,1⟩,⟨43,7,13,.first,.plus,3⟩,⟨215,7,13,.second,.reverseMinus,4⟩]⟩
theorem CPBench_9_min : optimal CPBench_9 :=
  checker_spec _ (.cut []) (by decide +kernel)
def CPBench_20 : Entry := ⟨[3, 21, 159], [⟨3,1,1,.second,.plus,2⟩,⟨21,3,3,.second,.plus,3⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨159,1,5,.second,.plus,5⟩]⟩
theorem CPBench_20_min : optimal CPBench_20 :=
  checker_spec _ (.cut [3, 21]) (by decide +kernel)
def CPBench_22 : Entry := ⟨[9], [⟨9,1,1,.second,.reverseMinus,3⟩]⟩
theorem CPBench_22_min : optimal CPBench_22 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_23 : Entry := ⟨[3, 19], [⟨3,1,1,.second,.plus,2⟩,⟨19,1,3,.first,.reverseMinus,4⟩]⟩
theorem CPBench_23_min : optimal CPBench_23 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_24 : Entry := ⟨[3, 25, 75], [⟨3,1,1,.second,.plus,2⟩,⟨25,1,3,.second,.reverseMinus,3⟩,⟨75,25,25,.second,.plus,2⟩]⟩
theorem CPBench_24_min : optimal CPBench_24 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_25 : Entry := ⟨[9, 11, 13, 173], [⟨9,1,1,.second,.reverseMinus,3⟩,⟨11,1,9,.first,.reverseMinus,1⟩,⟨13,1,9,.first,.reverseMinus,2⟩,⟨3,1,1,.second,.plus,2⟩,⟨173,3,11,.second,.plus,4⟩]⟩
theorem CPBench_25_min : optimal CPBench_25 :=
  checker_spec _ (.cut [9, 11, 13]) (by decide +kernel)
def CPBench_26 : Entry := ⟨[7, 53, 151], [⟨7,1,1,.second,.plus,3⟩,⟨23,1,7,.first,.reverseMinus,4⟩,⟨53,7,23,.second,.reverseMinus,1⟩,⟨151,1,23,.first,.reverseMinus,7⟩]⟩
theorem CPBench_26_min : optimal CPBench_26 :=
  checker_spec _ (.cut [7]) (by decide +kernel)
def CPBench_29 : Entry := ⟨[3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 507], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨11,1,3,.second,.plus,2⟩,⟨13,1,3,.second,.reverseMinus,2⟩,⟨15,1,1,.second,.plus,4⟩,⟨17,1,1,.second,.reverseMinus,4⟩,⟨19,1,3,.first,.reverseMinus,4⟩,⟨21,1,5,.second,.reverseMinus,2⟩,⟨23,1,3,.second,.plus,3⟩,⟨507,1,5,.first,.plus,9⟩]⟩
theorem CPBench_29_min : optimal CPBench_29 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_30 : Entry := ⟨[3, 5, 7, 121], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨121,1,7,.first,.plus,7⟩]⟩
theorem CPBench_30_min : optimal CPBench_30 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_31 : Entry := ⟨[3, 5, 7, 11, 125], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨11,1,3,.second,.plus,2⟩,⟨125,1,3,.first,.plus,7⟩]⟩
theorem CPBench_31_min : optimal CPBench_31 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_32 : Entry := ⟨[3, 5, 17], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨17,1,1,.second,.reverseMinus,4⟩]⟩
theorem CPBench_32_min : optimal CPBench_32 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_33 : Entry := ⟨[3, 5, 7], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩]⟩
theorem CPBench_33_min : optimal CPBench_33 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_34 : Entry := ⟨[5, 7, 11, 17, 25, 31, 71, 73, 389], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨11,1,5,.second,.reverseMinus,1⟩,⟨17,1,1,.second,.reverseMinus,4⟩,⟨25,1,7,.first,.plus,5⟩,⟨31,1,1,.second,.plus,5⟩,⟨71,1,7,.first,.reverseMinus,6⟩,⟨73,1,71,.first,.reverseMinus,1⟩,⟨389,11,25,.second,.plus,4⟩]⟩
theorem CPBench_34_min : optimal CPBench_34 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_35 : Entry := ⟨[5, 9, 13, 15, 17, 19, 33, 39, 47], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨13,1,5,.first,.reverseMinus,3⟩,⟨15,1,1,.second,.plus,4⟩,⟨17,1,1,.second,.reverseMinus,4⟩,⟨19,1,5,.second,.plus,2⟩,⟨33,1,1,.second,.reverseMinus,5⟩,⟨39,1,5,.second,.plus,3⟩,⟨47,1,15,.first,.reverseMinus,5⟩]⟩
theorem CPBench_35_min : optimal CPBench_35 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_36 : Entry := ⟨[3, 5, 7, 11, 29, 39, 43, 123], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨11,1,3,.second,.plus,2⟩,⟨29,1,3,.first,.plus,5⟩,⟨39,1,5,.second,.plus,3⟩,⟨43,1,11,.second,.plus,2⟩,⟨123,1,5,.first,.plus,7⟩]⟩
theorem CPBench_36_min : optimal CPBench_36 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_37 : Entry := ⟨[3, 9, 33, 45, 57, 73, 139, 143, 167, 273, 363, 571], [⟨3,1,1,.second,.plus,2⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨33,1,1,.second,.reverseMinus,5⟩,⟨45,3,3,.second,.plus,4⟩,⟨57,3,9,.first,.reverseMinus,4⟩,⟨73,1,9,.second,.reverseMinus,3⟩,⟨139,33,73,.first,.reverseMinus,1⟩,⟨143,1,9,.second,.plus,4⟩,⟨167,3,143,.first,.reverseMinus,3⟩,⟨273,9,33,.second,.reverseMinus,3⟩,⟨363,3,45,.second,.reverseMinus,3⟩,⟨571,1,143,.second,.plus,2⟩]⟩
theorem CPBench_37_min : optimal CPBench_37 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_41 : Entry := ⟨[3, 25, 75], [⟨3,1,1,.second,.plus,2⟩,⟨25,1,3,.second,.reverseMinus,3⟩,⟨75,25,25,.second,.plus,2⟩]⟩
theorem CPBench_41_min : optimal CPBench_41 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_42 : Entry := ⟨[5, 277, 621], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨69,1,5,.first,.reverseMinus,6⟩,⟨277,1,69,.second,.reverseMinus,2⟩,⟨621,69,69,.second,.reverseMinus,3⟩]⟩
theorem CPBench_42_min : optimal CPBench_42 :=
  checker_spec _ (.cut [5]) (by decide +kernel)
def CPBench_44 : Entry := ⟨[5, 21, 107], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨21,1,5,.second,.reverseMinus,2⟩,⟨107,1,21,.first,.plus,7⟩]⟩
theorem CPBench_44_min : optimal CPBench_44 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_45 : Entry := ⟨[3, 5, 7, 9, 31], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨31,1,1,.second,.plus,5⟩]⟩
theorem CPBench_45_min : optimal CPBench_45 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_47 : Entry := ⟨[3, 5, 7, 9, 15], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨15,1,1,.second,.plus,4⟩]⟩
theorem CPBench_47_min : optimal CPBench_47 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_48 : Entry := ⟨[3, 5, 7, 9, 127], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨127,1,1,.second,.plus,7⟩]⟩
theorem CPBench_48_min : optimal CPBench_48 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_49 : Entry := ⟨[3, 5, 7, 9, 15, 19, 21, 23, 29, 31, 33, 37, 41, 59, 61, 71, 99, 119, 195, 321, 351, 431], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨15,1,1,.second,.plus,4⟩,⟨19,1,3,.first,.reverseMinus,4⟩,⟨21,1,5,.second,.reverseMinus,2⟩,⟨23,1,3,.second,.plus,3⟩,⟨29,1,3,.first,.plus,5⟩,⟨31,1,1,.second,.plus,5⟩,⟨33,1,1,.second,.reverseMinus,5⟩,⟨37,1,5,.first,.reverseMinus,5⟩,⟨41,1,5,.second,.reverseMinus,3⟩,⟨59,1,5,.first,.plus,6⟩,⟨61,1,3,.first,.plus,6⟩,⟨71,1,7,.first,.reverseMinus,6⟩,⟨99,1,29,.first,.plus,7⟩,⟨119,1,9,.first,.plus,7⟩,⟨195,1,61,.first,.plus,8⟩,⟨321,1,5,.second,.reverseMinus,6⟩,⟨351,3,33,.first,.plus,7⟩,⟨431,5,351,.first,.reverseMinus,4⟩]⟩
theorem CPBench_49_min : optimal CPBench_49 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_54 : Entry := ⟨[11, 33, 35, 53, 103], [⟨33,1,1,.second,.reverseMinus,5⟩,⟨35,1,33,.first,.reverseMinus,1⟩,⟨103,33,35,.second,.reverseMinus,1⟩,⟨3,1,1,.second,.plus,2⟩,⟨11,1,3,.second,.plus,2⟩,⟨53,1,11,.first,.plus,6⟩]⟩
theorem CPBench_54_min : optimal CPBench_54 :=
  checker_spec _ (.cut [33, 35, 103]) (by decide +kernel)
def CPBench_55 : Entry := ⟨[5, 7, 25, 31, 63, 65, 67, 73, 97, 117, 165, 303], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨25,1,7,.first,.plus,5⟩,⟨31,1,1,.second,.plus,5⟩,⟨63,1,1,.second,.plus,6⟩,⟨65,1,1,.second,.reverseMinus,6⟩,⟨67,1,63,.first,.reverseMinus,2⟩,⟨73,1,65,.first,.reverseMinus,3⟩,⟨97,1,31,.first,.plus,7⟩,⟨117,5,7,.second,.reverseMinus,4⟩,⟨165,5,5,.second,.reverseMinus,5⟩,⟨303,25,97,.first,.plus,4⟩]⟩
theorem CPBench_55_min : optimal CPBench_55 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_59 : Entry := ⟨[3, 5, 7, 11, 17, 33, 35, 37, 87, 167, 207], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨11,1,3,.second,.plus,2⟩,⟨17,1,1,.second,.reverseMinus,4⟩,⟨33,1,1,.second,.reverseMinus,5⟩,⟨35,1,3,.first,.reverseMinus,5⟩,⟨37,1,5,.first,.reverseMinus,5⟩,⟨87,1,11,.second,.plus,3⟩,⟨167,5,7,.first,.reverseMinus,5⟩,⟨207,5,167,.first,.reverseMinus,3⟩]⟩
theorem CPBench_59_min : optimal CPBench_59 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_61 : Entry := ⟨[3, 5, 7, 9, 13, 15, 23, 25, 45, 95], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨13,1,3,.second,.reverseMinus,2⟩,⟨15,1,1,.second,.plus,4⟩,⟨23,1,3,.second,.plus,3⟩,⟨25,1,3,.second,.reverseMinus,3⟩,⟨45,1,13,.first,.reverseMinus,5⟩,⟨95,1,3,.second,.plus,5⟩]⟩
theorem CPBench_61_min : optimal CPBench_61 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_62 : Entry := ⟨[3, 5, 11, 17, 19, 23, 27, 31, 33, 35, 53, 63, 91, 109, 145, 165, 281, 305, 321], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨11,1,3,.second,.plus,2⟩,⟨17,1,1,.second,.reverseMinus,4⟩,⟨19,1,3,.first,.reverseMinus,4⟩,⟨23,1,3,.second,.plus,3⟩,⟨27,1,5,.first,.plus,5⟩,⟨31,1,1,.second,.plus,5⟩,⟨33,1,1,.second,.reverseMinus,5⟩,⟨35,1,3,.first,.reverseMinus,5⟩,⟨53,1,11,.first,.plus,6⟩,⟨63,1,1,.second,.plus,6⟩,⟨91,1,23,.second,.plus,2⟩,⟨109,1,19,.first,.plus,7⟩,⟨145,1,17,.first,.reverseMinus,7⟩,⟨165,1,91,.first,.plus,8⟩,⟨281,1,35,.second,.reverseMinus,3⟩,⟨305,1,19,.second,.reverseMinus,4⟩,⟨321,1,5,.second,.reverseMinus,6⟩]⟩
theorem CPBench_62_min : optimal CPBench_62 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_63 : Entry := ⟨[3, 7, 21, 23, 25, 45, 67, 75, 79, 171, 201, 509, 833, 969], [⟨3,1,1,.second,.plus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨21,3,3,.second,.plus,3⟩,⟨23,1,3,.second,.plus,3⟩,⟨25,1,3,.second,.reverseMinus,3⟩,⟨45,1,23,.second,.plus,1⟩,⟨67,1,3,.first,.reverseMinus,6⟩,⟨75,1,67,.first,.reverseMinus,3⟩,⟨79,1,75,.first,.reverseMinus,2⟩,⟨171,3,21,.second,.reverseMinus,3⟩,⟨201,1,25,.second,.reverseMinus,3⟩,⟨509,1,3,.first,.plus,9⟩,⟨833,79,201,.first,.reverseMinus,3⟩,⟨969,3,201,.first,.reverseMinus,8⟩]⟩
theorem CPBench_63_min : optimal CPBench_63 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_64 : Entry := ⟨[3, 19], [⟨3,1,1,.second,.plus,2⟩,⟨19,1,3,.first,.reverseMinus,4⟩]⟩
theorem CPBench_64_min : optimal CPBench_64 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_65 : Entry := ⟨[3, 5, 9, 13, 15, 19, 31, 35, 49, 51, 79, 85, 203, 339, 371, 499, 911], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨13,1,3,.second,.reverseMinus,2⟩,⟨15,1,1,.second,.plus,4⟩,⟨19,1,3,.first,.reverseMinus,4⟩,⟨31,1,1,.second,.plus,5⟩,⟨35,1,3,.first,.reverseMinus,5⟩,⟨49,1,3,.second,.reverseMinus,4⟩,⟨51,1,13,.second,.plus,2⟩,⟨79,1,5,.second,.plus,4⟩,⟨85,3,79,.first,.reverseMinus,1⟩,⟨203,1,51,.second,.plus,2⟩,⟨339,1,85,.second,.plus,2⟩,⟨371,1,339,.first,.reverseMinus,5⟩,⟨499,1,13,.first,.plus,9⟩,⟨911,13,79,.first,.reverseMinus,6⟩]⟩
theorem CPBench_65_min : optimal CPBench_65 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_66 : Entry := ⟨[3, 5, 13, 17], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨13,1,3,.second,.reverseMinus,2⟩,⟨17,1,1,.second,.reverseMinus,4⟩]⟩
theorem CPBench_66_min : optimal CPBench_66 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_67 : Entry := ⟨[3, 5, 7, 15, 65], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨15,1,1,.second,.plus,4⟩,⟨65,1,1,.second,.reverseMinus,6⟩]⟩
theorem CPBench_67_min : optimal CPBench_67 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_68 : Entry := ⟨[3, 5, 13, 21, 23, 39, 49, 59, 65, 87, 93, 267, 413, 437, 449, 575, 757], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨13,1,3,.second,.reverseMinus,2⟩,⟨21,1,5,.second,.reverseMinus,2⟩,⟨23,1,3,.second,.plus,3⟩,⟨39,1,5,.second,.plus,3⟩,⟨49,1,3,.second,.reverseMinus,4⟩,⟨59,1,5,.first,.plus,6⟩,⟨65,1,1,.second,.reverseMinus,6⟩,⟨87,1,23,.first,.reverseMinus,6⟩,⟨93,1,23,.second,.reverseMinus,2⟩,⟨267,13,59,.first,.reverseMinus,4⟩,⟨413,3,13,.second,.plus,5⟩,⟨437,3,413,.first,.reverseMinus,3⟩,⟨449,3,65,.first,.reverseMinus,7⟩,⟨575,1,449,.first,.plus,10⟩,⟨757,1,267,.first,.plus,10⟩]⟩
theorem CPBench_68_min : optimal CPBench_68 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_69 : Entry := ⟨[7, 105, 113, 509], [⟨7,1,1,.second,.plus,3⟩,⟨105,7,7,.second,.plus,4⟩,⟨113,1,7,.second,.reverseMinus,4⟩,⟨3,1,1,.second,.plus,2⟩,⟨509,1,3,.first,.plus,9⟩]⟩
theorem CPBench_69_min : optimal CPBench_69 :=
  checker_spec _ (.cut [7, 105, 113]) (by decide +kernel)
def CPBench_70 : Entry := ⟨[17, 21, 23, 205, 497, 527], [⟨17,1,1,.second,.reverseMinus,4⟩,⟨21,1,17,.first,.reverseMinus,2⟩,⟨23,1,21,.first,.reverseMinus,1⟩,⟨205,21,23,.second,.reverseMinus,3⟩,⟨527,17,17,.second,.plus,5⟩,⟨497,1,527,.first,.plus,10⟩]⟩
theorem CPBench_70_min : optimal CPBench_70 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_71 : Entry := ⟨[3, 9, 11, 15, 43, 91, 101, 137, 171, 255], [⟨3,1,1,.second,.plus,2⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨11,1,3,.second,.plus,2⟩,⟨15,1,1,.second,.plus,4⟩,⟨43,1,11,.second,.plus,2⟩,⟨91,3,11,.second,.reverseMinus,3⟩,⟨101,3,91,.first,.plus,6⟩,⟨137,1,9,.first,.reverseMinus,7⟩,⟨171,1,43,.second,.plus,2⟩,⟨255,1,1,.second,.plus,8⟩]⟩
theorem CPBench_71_min : optimal CPBench_71 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_72 : Entry := ⟨[3, 11, 69], [⟨3,1,1,.second,.plus,2⟩,⟨11,1,3,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨69,1,5,.first,.reverseMinus,6⟩]⟩
theorem CPBench_72_min : optimal CPBench_72 :=
  checker_spec _ (.cut [3, 11]) (by decide +kernel)
def CPBench_75 : Entry := ⟨[3, 7, 9, 11, 19, 31, 47], [⟨3,1,1,.second,.plus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨11,1,3,.second,.plus,2⟩,⟨19,1,3,.first,.reverseMinus,4⟩,⟨31,1,1,.second,.plus,5⟩,⟨47,1,3,.second,.plus,4⟩]⟩
theorem CPBench_75_min : optimal CPBench_75 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_77 : Entry := ⟨[5, 69, 553, 2483], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨69,1,5,.first,.reverseMinus,6⟩,⟨553,1,69,.second,.reverseMinus,3⟩,⟨77,1,69,.first,.reverseMinus,3⟩,⟨2483,5,77,.first,.plus,9⟩]⟩
theorem CPBench_77_min : optimal CPBench_77 :=
  checker_spec _ (.cut [5, 69, 553]) (by decide +kernel)
def CPBench_78 : Entry := ⟨[3, 11, 23, 25, 35, 53, 79, 407], [⟨3,1,1,.second,.plus,2⟩,⟨11,1,3,.second,.plus,2⟩,⟨23,1,3,.second,.plus,3⟩,⟨25,1,3,.second,.reverseMinus,3⟩,⟨35,1,3,.first,.reverseMinus,5⟩,⟨53,1,11,.first,.plus,6⟩,⟨79,11,35,.first,.reverseMinus,2⟩,⟨407,3,23,.first,.reverseMinus,7⟩]⟩
theorem CPBench_78_min : optimal CPBench_78 :=
  checker_spec _ (.count) (by decide +kernel)
def CPBench_80 : Entry := ⟨[3, 7, 9, 23, 25, 37, 543], [⟨3,1,1,.second,.plus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨23,1,3,.second,.plus,3⟩,⟨25,1,3,.second,.reverseMinus,3⟩,⟨37,1,9,.second,.reverseMinus,2⟩,⟨17,1,1,.second,.reverseMinus,4⟩,⟨543,1,17,.second,.plus,5⟩]⟩
theorem CPBench_80_min : optimal CPBench_80 :=
  checker_spec _ (.cut [3, 7, 9, 23, 25, 37]) (by decide +kernel)
def CPBench_82 : Entry := ⟨[3, 5, 7, 17, 23, 123], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨7,1,1,.second,.plus,3⟩,⟨17,1,1,.second,.reverseMinus,4⟩,⟨23,1,3,.second,.plus,3⟩,⟨123,1,5,.first,.plus,7⟩]⟩
theorem CPBench_82_min : optimal CPBench_82 :=
  checker_spec _ (.count) (by decide +kernel)
def FilterLower : List Entry := [CPBench_0, CPBench_2, CPBench_3, CPBench_4, CPBench_5, CPBench_6, CPBench_8, CPBench_9, CPBench_20, CPBench_22, CPBench_23, CPBench_24, CPBench_25, CPBench_26, CPBench_29, CPBench_30, CPBench_31, CPBench_32, CPBench_33, CPBench_34, CPBench_35, CPBench_36, CPBench_37, CPBench_41, CPBench_42, CPBench_44, CPBench_45, CPBench_47, CPBench_48, CPBench_49, CPBench_54, CPBench_55, CPBench_59, CPBench_61, CPBench_62, CPBench_63, CPBench_64, CPBench_65, CPBench_66, CPBench_67, CPBench_68, CPBench_69, CPBench_70, CPBench_71, CPBench_72, CPBench_75, CPBench_77, CPBench_78, CPBench_80, CPBench_82]
theorem FilterLower_optimal : ∀ e ∈ FilterLower, optimal e := by
  intro e h
  simp only [FilterLower, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact CPBench_0_min
  · exact CPBench_2_min
  · exact CPBench_3_min
  · exact CPBench_4_min
  · exact CPBench_5_min
  · exact CPBench_6_min
  · exact CPBench_8_min
  · exact CPBench_9_min
  · exact CPBench_20_min
  · exact CPBench_22_min
  · exact CPBench_23_min
  · exact CPBench_24_min
  · exact CPBench_25_min
  · exact CPBench_26_min
  · exact CPBench_29_min
  · exact CPBench_30_min
  · exact CPBench_31_min
  · exact CPBench_32_min
  · exact CPBench_33_min
  · exact CPBench_34_min
  · exact CPBench_35_min
  · exact CPBench_36_min
  · exact CPBench_37_min
  · exact CPBench_41_min
  · exact CPBench_42_min
  · exact CPBench_44_min
  · exact CPBench_45_min
  · exact CPBench_47_min
  · exact CPBench_48_min
  · exact CPBench_49_min
  · exact CPBench_54_min
  · exact CPBench_55_min
  · exact CPBench_59_min
  · exact CPBench_61_min
  · exact CPBench_62_min
  · exact CPBench_63_min
  · exact CPBench_64_min
  · exact CPBench_65_min
  · exact CPBench_66_min
  · exact CPBench_67_min
  · exact CPBench_68_min
  · exact CPBench_69_min
  · exact CPBench_70_min
  · exact CPBench_71_min
  · exact CPBench_72_min
  · exact CPBench_75_min
  · exact CPBench_77_min
  · exact CPBench_78_min
  · exact CPBench_80_min
  · exact CPBench_82_min
#print axioms FilterLower_optimal
end DSPLower
