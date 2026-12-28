import Lower
namespace DSPLower
open Q15Upper
set_option maxRecDepth 20000
set_option maxHeartbeats 2000000
-- Zero-based positions in the public banks. Every gate is replayed here.

def Q15Bank00_0 : Entry := ⟨[], []⟩
theorem Q15Bank00_0_min : optimal Q15Bank00_0 :=
  checker_spec _ (.count) (by decide +kernel)
def Q15Bank00_1 : Entry := ⟨[5, 8167], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨25,5,5,.second,.reverseMinus,2⟩,⟨8167,1,25,.first,.plus,13⟩]⟩
theorem Q15Bank00_1_min : optimal Q15Bank00_1 :=
  checker_spec _ (.modSearch 10) (by decide +kernel)
def Q15Bank00_3 : Entry := ⟨[11, 4095], [⟨4095,1,1,.second,.plus,12⟩,⟨3,1,1,.second,.plus,2⟩,⟨11,1,3,.second,.plus,2⟩]⟩
theorem Q15Bank00_3_min : optimal Q15Bank00_3 :=
  checker_spec _ (.modSearch 6) (by decide +kernel)
def Q15Bank00_4 : Entry := ⟨[11, 16369], [⟨15,1,1,.second,.plus,4⟩,⟨11,1,15,.first,.minus,2⟩,⟨16369,1,15,.first,.plus,14⟩]⟩
theorem Q15Bank00_4_min : optimal Q15Bank00_4 :=
  checker_spec _ (.modSearch 6) (by decide +kernel)
def Q15Bank00_5 : Entry := ⟨[11, 16383], [⟨16383,1,1,.second,.plus,14⟩,⟨3,1,1,.second,.plus,2⟩,⟨11,1,3,.second,.plus,2⟩]⟩
theorem Q15Bank00_5_min : optimal Q15Bank00_5 :=
  checker_spec _ (.modSearch 7) (by decide +kernel)
def Q15Bank00_7 : Entry := ⟨[11, 32761], [⟨7,1,1,.second,.plus,3⟩,⟨11,1,7,.first,.reverseMinus,2⟩,⟨32761,1,7,.first,.plus,15⟩]⟩
theorem Q15Bank00_7_min : optimal Q15Bank00_7 :=
  checker_spec _ (.modSearch 5) (by decide +kernel)
def Q15Bank00_8 : Entry := ⟨[11, 32767], [⟨32767,1,1,.second,.plus,15⟩,⟨3,1,1,.second,.plus,2⟩,⟨11,1,3,.second,.plus,2⟩]⟩
theorem Q15Bank00_8_min : optimal Q15Bank00_8 :=
  checker_spec _ (.modSearch 5) (by decide +kernel)
def Q15Bank00_9 : Entry := ⟨[25], [⟨3,1,1,.second,.plus,2⟩,⟨25,1,3,.second,.reverseMinus,3⟩]⟩
theorem Q15Bank00_9_min : optimal Q15Bank00_9 :=
  checker_spec _ (.modSearch 4) (by decide +kernel)
def Q15Bank00_10 : Entry := ⟨[25, 32767], [⟨32767,1,1,.second,.plus,15⟩,⟨3,1,1,.second,.plus,2⟩,⟨25,1,3,.second,.reverseMinus,3⟩]⟩
theorem Q15Bank00_10_min : optimal Q15Bank00_10 :=
  checker_spec _ (.modSearch 5) (by decide +kernel)
def Q15Bank00_16 : Entry := ⟨[33, 16375], [⟨33,1,1,.second,.reverseMinus,5⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨16375,1,9,.first,.plus,14⟩]⟩
theorem Q15Bank00_16_min : optimal Q15Bank00_16 :=
  checker_spec _ (.modSearch 8) (by decide +kernel)
def Q15Bank00_18 : Entry := ⟨[33, 32751], [⟨33,1,1,.second,.reverseMinus,5⟩,⟨17,1,1,.second,.reverseMinus,4⟩,⟨32751,1,17,.first,.plus,15⟩]⟩
theorem Q15Bank00_18_min : optimal Q15Bank00_18 :=
  checker_spec _ (.modSearch 9) (by decide +kernel)
def Q15Bank00_21 : Entry := ⟨[51], [⟨3,1,1,.second,.plus,2⟩,⟨51,3,3,.second,.reverseMinus,4⟩]⟩
theorem Q15Bank00_21_min : optimal Q15Bank00_21 :=
  checker_spec _ (.modSearch 4) (by decide +kernel)
def Q15Bank00_22 : Entry := ⟨[51, 32767], [⟨32767,1,1,.second,.plus,15⟩,⟨3,1,1,.second,.plus,2⟩,⟨51,3,3,.second,.reverseMinus,4⟩]⟩
theorem Q15Bank00_22_min : optimal Q15Bank00_22 :=
  checker_spec _ (.modSearch 5) (by decide +kernel)
def Q15Bank00_23 : Entry := ⟨[63], [⟨63,1,1,.second,.plus,6⟩]⟩
theorem Q15Bank00_23_min : optimal Q15Bank00_23 :=
  checker_spec _ (.count) (by decide +kernel)
def Q15Bank00_24 : Entry := ⟨[63, 32767], [⟨63,1,1,.second,.plus,6⟩,⟨32767,1,1,.second,.plus,15⟩]⟩
theorem Q15Bank00_24_min : optimal Q15Bank00_24 :=
  checker_spec _ (.count) (by decide +kernel)
def Q15Bank00_27 : Entry := ⟨[69, 8191], [⟨8191,1,1,.second,.plus,13⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨69,1,5,.first,.reverseMinus,6⟩]⟩
theorem Q15Bank00_27_min : optimal Q15Bank00_27 :=
  checker_spec _ (.modSearch 7) (by decide +kernel)
def Q15Bank00_28 : Entry := ⟨[69, 32763], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨69,1,5,.first,.reverseMinus,6⟩,⟨32763,1,5,.first,.plus,15⟩]⟩
theorem Q15Bank00_28_min : optimal Q15Bank00_28 :=
  checker_spec _ (.modSearch 7) (by decide +kernel)
def Q15Bank00_29 : Entry := ⟨[75], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨75,5,5,.second,.plus,4⟩]⟩
theorem Q15Bank00_29_min : optimal Q15Bank00_29 :=
  checker_spec _ (.modSearch 5) (by decide +kernel)
def Q15Bank00_30 : Entry := ⟨[75, 32767], [⟨32767,1,1,.second,.plus,15⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨75,5,5,.second,.plus,4⟩]⟩
theorem Q15Bank00_30_min : optimal Q15Bank00_30 :=
  checker_spec _ (.modSearch 5) (by decide +kernel)
def Q15Bank01_6 : Entry := ⟨[113, 8191], [⟨8191,1,1,.second,.plus,13⟩,⟨7,1,1,.second,.plus,3⟩,⟨113,1,7,.second,.reverseMinus,4⟩]⟩
theorem Q15Bank01_6_min : optimal Q15Bank01_6 :=
  checker_spec _ (.modSearch 7) (by decide +kernel)
def Q15Bank01_11 : Entry := ⟨[135, 4087], [⟨9,1,1,.second,.reverseMinus,3⟩,⟨135,9,9,.second,.plus,4⟩,⟨4087,1,9,.first,.plus,12⟩]⟩
theorem Q15Bank01_11_min : optimal Q15Bank01_11 :=
  checker_spec _ (.modSearch 5) (by decide +kernel)
def Q15Bank02_14 : Entry := ⟨[251], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨251,1,5,.first,.plus,8⟩]⟩
theorem Q15Bank02_14_min : optimal Q15Bank02_14 :=
  checker_spec _ (.modSearch 4) (by decide +kernel)
def Q15Bank02_15 : Entry := ⟨[251, 1785], [⟨255,1,1,.second,.plus,8⟩,⟨251,1,255,.first,.minus,2⟩,⟨1785,255,255,.second,.plus,3⟩]⟩
theorem Q15Bank02_15_min : optimal Q15Bank02_15 :=
  checker_spec _ (.modSearch 6) (by decide +kernel)
def Q15Bank02_18 : Entry := ⟨[251, 8191], [⟨8191,1,1,.second,.plus,13⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨251,1,5,.first,.plus,8⟩]⟩
theorem Q15Bank02_18_min : optimal Q15Bank02_18 :=
  checker_spec _ (.modSearch 8) (by decide +kernel)
def Q15Bank02_21 : Entry := ⟨[251, 32767], [⟨32767,1,1,.second,.plus,15⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨251,1,5,.first,.plus,8⟩]⟩
theorem Q15Bank02_21_min : optimal Q15Bank02_21 :=
  checker_spec _ (.modSearch 10) (by decide +kernel)
def Q15Bank05_5 : Entry := ⟨[503, 2047], [⟨2047,1,1,.second,.plus,11⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨503,1,9,.first,.plus,9⟩]⟩
theorem Q15Bank05_5_min : optimal Q15Bank05_5 :=
  checker_spec _ (.modSearch 7) (by decide +kernel)
def Q15Bank05_6 : Entry := ⟨[503, 8191], [⟨8191,1,1,.second,.plus,13⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨503,1,9,.first,.plus,9⟩]⟩
theorem Q15Bank05_6_min : optimal Q15Bank05_6 :=
  checker_spec _ (.modSearch 9) (by decide +kernel)
def Q15Bank05_11 : Entry := ⟨[511, 515], [⟨511,1,1,.second,.plus,9⟩,⟨515,1,511,.first,.reverseMinus,2⟩]⟩
theorem Q15Bank05_11_min : optimal Q15Bank05_11 :=
  checker_spec _ (.count) (by decide +kernel)
def Q15Bank05_12 : Entry := ⟨[511, 2059], [⟨511,1,1,.second,.plus,9⟩,⟨15,1,1,.second,.plus,4⟩,⟨2059,15,511,.second,.reverseMinus,2⟩]⟩
theorem Q15Bank05_12_min : optimal Q15Bank05_12 :=
  checker_spec _ (.modSearch 6) (by decide +kernel)
def Q15Bank05_13 : Entry := ⟨[515, 32703], [⟨257,1,1,.second,.reverseMinus,8⟩,⟨515,1,257,.second,.reverseMinus,1⟩,⟨32703,257,515,.second,.plus,6⟩]⟩
theorem Q15Bank05_13_min : optimal Q15Bank05_13 :=
  checker_spec _ (.modSearch 5) (by decide +kernel)
def Q15Bank09_8 : Entry := ⟨[991, 4127], [⟨31,1,1,.second,.plus,5⟩,⟨991,1,31,.second,.plus,5⟩,⟨4127,1,31,.first,.reverseMinus,12⟩]⟩
theorem Q15Bank09_8_min : optimal Q15Bank09_8 :=
  checker_spec _ (.modSearch 6) (by decide +kernel)
def Q15Bank18_22 : Entry := ⟨[2031, 8129], [⟨127,1,1,.second,.plus,7⟩,⟨2031,1,127,.second,.plus,4⟩,⟨8129,1,127,.second,.reverseMinus,6⟩]⟩
theorem Q15Bank18_22_min : optimal Q15Bank18_22 :=
  checker_spec _ (.modSearch 8) (by decide +kernel)
def Q15Bank63_27 : Entry := ⟨[32767], [⟨32767,1,1,.second,.plus,15⟩]⟩
theorem Q15Bank63_27_min : optimal Q15Bank63_27 :=
  checker_spec _ (.count) (by decide +kernel)
def FFTLower : List Entry := [Q15Bank00_0, Q15Bank00_1, Q15Bank00_3, Q15Bank00_4, Q15Bank00_5, Q15Bank00_7, Q15Bank00_8, Q15Bank00_9, Q15Bank00_10, Q15Bank00_16, Q15Bank00_18, Q15Bank00_21, Q15Bank00_22, Q15Bank00_23, Q15Bank00_24, Q15Bank00_27, Q15Bank00_28, Q15Bank00_29, Q15Bank00_30, Q15Bank01_6, Q15Bank01_11, Q15Bank02_14, Q15Bank02_15, Q15Bank02_18, Q15Bank02_21, Q15Bank05_5, Q15Bank05_6, Q15Bank05_11, Q15Bank05_12, Q15Bank05_13, Q15Bank09_8, Q15Bank18_22, Q15Bank63_27]
theorem FFTLower_optimal : ∀ e ∈ FFTLower, optimal e := by
  intro e h
  simp only [FFTLower, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Q15Bank00_0_min
  · exact Q15Bank00_1_min
  · exact Q15Bank00_3_min
  · exact Q15Bank00_4_min
  · exact Q15Bank00_5_min
  · exact Q15Bank00_7_min
  · exact Q15Bank00_8_min
  · exact Q15Bank00_9_min
  · exact Q15Bank00_10_min
  · exact Q15Bank00_16_min
  · exact Q15Bank00_18_min
  · exact Q15Bank00_21_min
  · exact Q15Bank00_22_min
  · exact Q15Bank00_23_min
  · exact Q15Bank00_24_min
  · exact Q15Bank00_27_min
  · exact Q15Bank00_28_min
  · exact Q15Bank00_29_min
  · exact Q15Bank00_30_min
  · exact Q15Bank01_6_min
  · exact Q15Bank01_11_min
  · exact Q15Bank02_14_min
  · exact Q15Bank02_15_min
  · exact Q15Bank02_18_min
  · exact Q15Bank02_21_min
  · exact Q15Bank05_5_min
  · exact Q15Bank05_6_min
  · exact Q15Bank05_11_min
  · exact Q15Bank05_12_min
  · exact Q15Bank05_13_min
  · exact Q15Bank09_8_min
  · exact Q15Bank18_22_min
  · exact Q15Bank63_27_min
#print axioms FFTLower_optimal
end DSPLower
