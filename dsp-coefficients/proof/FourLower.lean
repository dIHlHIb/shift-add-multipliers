import Early
namespace DSPLower
open Q15Upper
set_option maxRecDepth 20000
set_option maxHeartbeats 2000000

-- Shared period-17 certificate. The tree is just a fast predicate.
-- Each pair below is checked against it in the kernel.
private def forbidden (z : Nat) : Bool :=
  z < 32768 && z%2 == 1 &&
  (if z < 491 then (if z < 367 then (if z < 339 then (if z < 285 then (z == 43) else (z == 285)) else (if z < 357 then (z == 339) else (z == 357))) else (if z < 439 then (if z < 435 then (z == 367) else (z == 435)) else (if z < 459 then (z == 439) else (z == 459)))) else
  (if z < 927 then (if z < 753 then (if z < 653 then (if z < 525 then (z == 491) else (z == 525)) else (if z < 703 then (z == 653) else (z == 703))) else (if z < 887 then (if z < 873 then (z == 753) else (z == 873)) else (if z < 923 then (z == 887) else (z == 923)))) else
  (if z < 1201 then (if z < 979 then (if z < 953 then (if z < 949 then (z == 927) else (z == 949)) else (if z < 977 then (z == 953) else (z == 977))) else (if z < 997 then (if z < 983 then (z == 979) else (z == 983)) else (if z < 1085 then (z == 997) else (z == 1085)))) else
  (if z < 1975 then (if z < 1737 then (if z < 1439 then (if z < 1307 then (z == 1201) else (z == 1307)) else (if z < 1549 then (z == 1439) else (z == 1549))) else (if z < 1819 then (if z < 1781 then (z == 1737) else (z == 1781)) else (if z < 1835 then (z == 1819) else (z == 1835)))) else
  (if z < 3835 then (if z < 2961 then (if z < 2109 then (if z < 2001 then (z == 1975) else (z == 2001)) else (if z < 2311 then (z == 2109) else (z == 2311))) else (if z < 3311 then (if z < 3077 then (z == 2961) else (z == 3077)) else (if z < 3561 then (z == 3311) else (z == 3561)))) else
  (if z < 7103 then (if z < 4075 then (if z < 4047 then (if z < 3951 then (z == 3835) else (z == 3951)) else (if z < 4061 then (z == 4047) else (z == 4061))) else (if z < 4321 then (if z < 4083 then (z == 4075) else (z == 4083)) else (if z < 5057 then (z == 4321) else (z == 5057)))) else
  (if z < 11901 then (if z < 8145 then (if z < 7189 then (if z < 7177 then (z == 7103) else (z == 7177)) else (if z < 7473 then (z == 7189) else (z == 7473))) else (if z < 11261 then (if z < 8163 then (z == 8145) else (z == 8163)) else (if z < 11275 then (z == 11261) else (z == 11275)))) else
  (if z < 16287 then (if z < 15905 then (if z < 15383 then (if z < 14191 then (z == 11901) else (z == 14191)) else (if z < 15837 then (z == 15383) else (z == 15837))) else (if z < 16225 then (if z < 15911 then (z == 15905) else (z == 15911)) else (if z < 16273 then (z == 16225) else (z == 16273)))) else
  (if z < 31823 then (if z < 16371 then (if z < 16317 then (if z < 16315 then (z == 16287) else (z == 16315)) else (if z < 16343 then (z == 16317) else (z == 16343))) else (if z < 29535 then (if z < 29291 then (z == 16371) else (z == 29291)) else (if z < 29665 then (z == 29535) else (z == 29665)))) else
  (if z < 32741 then (if z < 32545 then (if z < 32303 then (if z < 32177 then (z == 31823) else (z == 32177)) else (if z < 32515 then (z == 32303) else (z == 32515))) else (if z < 32655 then (if z < 32647 then (z == 32545) else (z == 32647)) else (if z < 32701 then (z == 32655) else (z == 32701)))) else
  (z == 32741)))))))))))
private def first : List Nat := [0, 1, 2, 3, 4, 5, 7, 8, 9, 15, 16, 17, 31, 32, 33, 63, 64, 65, 127, 128, 129, 255, 256, 257, 511, 512, 513, 1023, 1024, 1025, 2047, 2048, 2049, 4095, 4096, 4097, 8191, 8192, 8193, 16383, 16384, 16385, 32767, 32768, 32769, 65535, 65536, 65537, 98304, 114688, 122880, 126976, 129024, 130048, 130560, 130816, 130944, 131008, 131040, 131056, 131064, 131068, 131070]
private def good (h : Nat) := !forbidden h && clean forbidden (outputs 17 131071 1 h) && clean forbidden (outputs 17 131071 h h)
private theorem good0 : good 0 = true := by decide +kernel
private theorem good1 : good 1 = true := by decide +kernel
private theorem good2 : good 2 = true := by decide +kernel
private theorem good3 : good 3 = true := by decide +kernel
private theorem good4 : good 4 = true := by decide +kernel
private theorem good5 : good 5 = true := by decide +kernel
private theorem good7 : good 7 = true := by decide +kernel
private theorem good8 : good 8 = true := by decide +kernel
private theorem good9 : good 9 = true := by decide +kernel
private theorem good15 : good 15 = true := by decide +kernel
private theorem good16 : good 16 = true := by decide +kernel
private theorem good17 : good 17 = true := by decide +kernel
private theorem good31 : good 31 = true := by decide +kernel
private theorem good32 : good 32 = true := by decide +kernel
private theorem good33 : good 33 = true := by decide +kernel
private theorem good63 : good 63 = true := by decide +kernel
private theorem good64 : good 64 = true := by decide +kernel
private theorem good65 : good 65 = true := by decide +kernel
private theorem good127 : good 127 = true := by decide +kernel
private theorem good128 : good 128 = true := by decide +kernel
private theorem good129 : good 129 = true := by decide +kernel
private theorem good255 : good 255 = true := by decide +kernel
private theorem good256 : good 256 = true := by decide +kernel
private theorem good257 : good 257 = true := by decide +kernel
private theorem good511 : good 511 = true := by decide +kernel
private theorem good512 : good 512 = true := by decide +kernel
private theorem good513 : good 513 = true := by decide +kernel
private theorem good1023 : good 1023 = true := by decide +kernel
private theorem good1024 : good 1024 = true := by decide +kernel
private theorem good1025 : good 1025 = true := by decide +kernel
private theorem good2047 : good 2047 = true := by decide +kernel
private theorem good2048 : good 2048 = true := by decide +kernel
private theorem good2049 : good 2049 = true := by decide +kernel
private theorem good4095 : good 4095 = true := by decide +kernel
private theorem good4096 : good 4096 = true := by decide +kernel
private theorem good4097 : good 4097 = true := by decide +kernel
private theorem good8191 : good 8191 = true := by decide +kernel
private theorem good8192 : good 8192 = true := by decide +kernel
private theorem good8193 : good 8193 = true := by decide +kernel
private theorem good16383 : good 16383 = true := by decide +kernel
private theorem good16384 : good 16384 = true := by decide +kernel
private theorem good16385 : good 16385 = true := by decide +kernel
private theorem good32767 : good 32767 = true := by decide +kernel
private theorem good32768 : good 32768 = true := by decide +kernel
private theorem good32769 : good 32769 = true := by decide +kernel
private theorem good65535 : good 65535 = true := by decide +kernel
private theorem good65536 : good 65536 = true := by decide +kernel
private theorem good65537 : good 65537 = true := by decide +kernel
private theorem good98304 : good 98304 = true := by decide +kernel
private theorem good114688 : good 114688 = true := by decide +kernel
private theorem good122880 : good 122880 = true := by decide +kernel
private theorem good126976 : good 126976 = true := by decide +kernel
private theorem good129024 : good 129024 = true := by decide +kernel
private theorem good130048 : good 130048 = true := by decide +kernel
private theorem good130560 : good 130560 = true := by decide +kernel
private theorem good130816 : good 130816 = true := by decide +kernel
private theorem good130944 : good 130944 = true := by decide +kernel
private theorem good131008 : good 131008 = true := by decide +kernel
private theorem good131040 : good 131040 = true := by decide +kernel
private theorem good131056 : good 131056 = true := by decide +kernel
private theorem good131064 : good 131064 = true := by decide +kernel
private theorem good131068 : good 131068 = true := by decide +kernel
private theorem good131070 : good 131070 = true := by decide +kernel
private theorem screened : screen 17 131071 first forbidden = true := by
  simp only [screen, Bool.and_eq_true]
  constructor
  · decide +kernel
  · change first.all good = true
    simp only [first,List.all_cons,List.all_nil,Bool.and_true, good0, good1, good2, good3, good4, good5, good7, good8, good9, good15, good16, good17, good31, good32, good33, good63, good64, good65, good127, good128, good129, good255, good256, good257, good511, good512, good513, good1023, good1024, good1025, good2047, good2048, good2049, good4095, good4096, good4097, good8191, good8192, good8193, good16383, good16384, good16385, good32767, good32768, good32769, good65535, good65536, good65537, good98304, good114688, good122880, good126976, good129024, good130048, good130560, good130816, good130944, good131008, good131040, good131056, good131064, good131068, good131070]
def Q15Bank00_20 : Entry := ⟨[43, 32303], [⟨63,1,1,.second,.plus,6⟩,⟨47,1,63,.first,.minus,4⟩,⟨43,1,47,.first,.minus,2⟩,⟨32303,63,47,.first,.reverseMinus,9⟩]⟩
theorem Q15Bank00_20_min : optimal Q15Bank00_20 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    43 32303 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank02_26 : Entry := ⟨[285, 16225], [⟨31,1,1,.second,.plus,5⟩,⟨127,1,1,.second,.plus,7⟩,⟨285,31,127,.second,.reverseMinus,1⟩,⟨16225,31,127,.second,.plus,7⟩]⟩
theorem Q15Bank02_26_min : optimal Q15Bank02_26 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    285 16225 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank03_14 : Entry := ⟨[339, 32655], [⟨7,1,1,.second,.plus,3⟩,⟨113,1,7,.second,.reverseMinus,4⟩,⟨32655,1,113,.first,.plus,15⟩,⟨339,113,113,.second,.plus,2⟩]⟩
theorem Q15Bank03_14_min : optimal Q15Bank03_14 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    339 32655 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank03_24 : Entry := ⟨[357, 367], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨11,1,5,.second,.reverseMinus,1⟩,⟨357,5,11,.second,.reverseMinus,5⟩,⟨367,5,357,.first,.reverseMinus,1⟩]⟩
theorem Q15Bank03_24_min : optimal Q15Bank03_24 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    357 367 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank04_17 : Entry := ⟨[435, 927], [⟨3,1,1,.second,.plus,2⟩,⟨29,1,3,.first,.plus,5⟩,⟨927,1,29,.second,.plus,5⟩,⟨435,29,29,.second,.plus,4⟩]⟩
theorem Q15Bank04_17_min : optimal Q15Bank04_17 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    435 927 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank04_18 : Entry := ⟨[435, 29665], [⟨31,1,1,.second,.plus,5⟩,⟨29,1,31,.first,.minus,1⟩,⟨29665,31,29,.second,.plus,10⟩,⟨435,29,29,.second,.plus,4⟩]⟩
theorem Q15Bank04_18_min : optimal Q15Bank04_18 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    435 29665 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank04_19 : Entry := ⟨[439, 8145], [⟨63,1,1,.second,.plus,6⟩,⟨47,1,63,.first,.minus,4⟩,⟨8145,1,47,.first,.plus,13⟩,⟨439,63,47,.second,.reverseMinus,3⟩]⟩
theorem Q15Bank04_19_min : optimal Q15Bank04_19 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    439 8145 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank04_24 : Entry := ⟨[459, 29291], [⟨17,1,1,.second,.reverseMinus,4⟩,⟨85,17,17,.second,.reverseMinus,2⟩,⟨459,17,85,.first,.plus,5⟩,⟨29291,85,459,.second,.plus,6⟩]⟩
theorem Q15Bank04_24_min : optimal Q15Bank04_24 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    459 29291 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank05_3 : Entry := ⟨[491, 7189], [⟨7,1,1,.second,.plus,3⟩,⟨21,7,7,.second,.plus,2⟩,⟨491,1,21,.first,.plus,9⟩,⟨7189,7,21,.first,.reverseMinus,10⟩]⟩
theorem Q15Bank05_3_min : optimal Q15Bank05_3 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    491 7189 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank05_16 : Entry := ⟨[525, 15837], [⟨31,1,1,.second,.plus,5⟩,⟨35,1,31,.first,.reverseMinus,2⟩,⟨15837,31,35,.first,.plus,9⟩,⟨525,35,35,.second,.plus,4⟩]⟩
theorem Q15Bank05_16_min : optimal Q15Bank05_16 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    525 15837 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank06_4 : Entry := ⟨[653, 4083], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨13,1,5,.first,.reverseMinus,3⟩,⟨4083,1,13,.first,.plus,12⟩,⟨653,5,13,.first,.reverseMinus,7⟩]⟩
theorem Q15Bank06_4_min : optimal Q15Bank06_4 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    653 4083 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank06_5 : Entry := ⟨[653, 16371], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨13,1,5,.first,.reverseMinus,3⟩,⟨16371,1,13,.first,.plus,14⟩,⟨653,5,13,.first,.reverseMinus,7⟩]⟩
theorem Q15Bank06_5_min : optimal Q15Bank06_5 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    653 16371 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank06_20 : Entry := ⟨[703, 32647], [⟨7,1,1,.second,.plus,3⟩,⟨255,1,1,.second,.plus,8⟩,⟨32647,7,255,.second,.reverseMinus,7⟩,⟨703,7,255,.first,.reverseMinus,6⟩]⟩
theorem Q15Bank06_20_min : optimal Q15Bank06_20 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    703 32647 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank06_29 : Entry := ⟨[753, 16315], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨251,1,5,.first,.plus,8⟩,⟨753,251,251,.second,.plus,2⟩,⟨16315,251,251,.second,.reverseMinus,6⟩]⟩
theorem Q15Bank06_29_min : optimal Q15Bank06_29 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    753 16315 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank07_28 : Entry := ⟨[873, 2001], [⟨127,1,1,.second,.plus,7⟩,⟨125,1,127,.first,.minus,1⟩,⟨2001,1,125,.second,.reverseMinus,4⟩,⟨873,127,125,.second,.plus,3⟩]⟩
theorem Q15Bank07_28_min : optimal Q15Bank07_28 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    873 2001 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank08_2 : Entry := ⟨[887, 923], [⟨9,1,1,.second,.reverseMinus,3⟩,⟨7,1,1,.second,.plus,3⟩,⟨887,9,7,.second,.plus,7⟩,⟨923,9,887,.first,.reverseMinus,2⟩]⟩
theorem Q15Bank08_2_min : optimal Q15Bank08_2 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    887 923 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank08_3 : Entry := ⟨[887, 29535], [⟨7,1,1,.second,.plus,3⟩,⟨895,1,7,.second,.plus,7⟩,⟨887,1,895,.first,.minus,3⟩,⟨29535,895,895,.second,.reverseMinus,5⟩]⟩
theorem Q15Bank08_3_min : optimal Q15Bank08_3 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    887 29535 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank08_22 : Entry := ⟨[949, 3077], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨1029,1,5,.first,.reverseMinus,10⟩,⟨3077,1,1029,.first,.reverseMinus,11⟩,⟨949,5,1029,.first,.minus,4⟩]⟩
theorem Q15Bank08_22_min : optimal Q15Bank08_22 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    949 3077 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank08_24 : Entry := ⟨[953, 16273], [⟨9,1,1,.second,.reverseMinus,3⟩,⟨1025,1,1,.second,.reverseMinus,10⟩,⟨953,9,1025,.first,.minus,3⟩,⟨16273,1025,953,.second,.reverseMinus,4⟩]⟩
theorem Q15Bank08_24_min : optimal Q15Bank08_24 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    953 16273 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank08_25 : Entry := ⟨[953, 32545], [⟨7,1,1,.second,.plus,3⟩,⟨1017,1,7,.first,.plus,10⟩,⟨32545,1,1017,.second,.reverseMinus,5⟩,⟨953,1,1017,.first,.minus,6⟩]⟩
theorem Q15Bank08_25_min : optimal Q15Bank08_25 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    953 32545 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank09_0 : Entry := ⟨[977, 15911], [⟨31,1,1,.second,.plus,5⟩,⟨1985,1,31,.second,.reverseMinus,6⟩,⟨977,31,1985,.output,.reverseMinus,1⟩,⟨15911,31,1985,.second,.reverseMinus,3⟩]⟩
theorem Q15Bank09_0_min : optimal Q15Bank09_0 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    977 15911 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank09_1 : Entry := ⟨[977, 31823], [⟨3,1,1,.second,.plus,2⟩,⟨1025,1,1,.second,.reverseMinus,10⟩,⟨977,3,1025,.first,.minus,4⟩,⟨31823,1025,977,.first,.plus,5⟩]⟩
theorem Q15Bank09_1_min : optimal Q15Bank09_1 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    977 31823 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank09_2 : Entry := ⟨[979, 1201], [⟨15,1,1,.second,.plus,4⟩,⟨241,1,15,.second,.reverseMinus,4⟩,⟨979,15,241,.second,.reverseMinus,2⟩,⟨1201,15,241,.first,.reverseMinus,6⟩]⟩
theorem Q15Bank09_2_min : optimal Q15Bank09_2 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    979 1201 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank09_4 : Entry := ⟨[983, 15905], [⟨33,1,1,.second,.reverseMinus,5⟩,⟨991,1,33,.first,.plus,10⟩,⟨983,1,991,.first,.minus,3⟩,⟨15905,33,991,.first,.plus,9⟩]⟩
theorem Q15Bank09_4_min : optimal Q15Bank09_4 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    983 15905 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank09_13 : Entry := ⟨[997, 7473], [⟨9,1,1,.second,.reverseMinus,3⟩,⟨503,1,9,.first,.plus,9⟩,⟨997,9,503,.second,.plus,1⟩,⟨7473,503,997,.second,.plus,3⟩]⟩
theorem Q15Bank09_13_min : optimal Q15Bank09_13 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    997 7473 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank10_7 : Entry := ⟨[1085, 1737], [⟨7,1,1,.second,.plus,3⟩,⟨217,7,7,.second,.plus,5⟩,⟨1737,1,217,.second,.reverseMinus,3⟩,⟨1085,217,217,.second,.reverseMinus,2⟩]⟩
theorem Q15Bank10_7_min : optimal Q15Bank10_7 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    1085 1737 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank12_29 : Entry := ⟨[1307, 32741], [⟨5,1,1,.second,.reverseMinus,2⟩,⟨27,1,5,.first,.plus,5⟩,⟨32741,1,27,.first,.plus,15⟩,⟨1307,5,27,.first,.reverseMinus,8⟩]⟩
theorem Q15Bank12_29_min : optimal Q15Bank12_29 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    1307 32741 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank13_29 : Entry := ⟨[1439, 3835], [⟨15,1,1,.second,.plus,4⟩,⟨959,1,15,.second,.plus,6⟩,⟨3835,1,959,.second,.plus,2⟩,⟨1439,15,959,.first,.reverseMinus,5⟩]⟩
theorem Q15Bank13_29_min : optimal Q15Bank13_29 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    1439 3835 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank14_16 : Entry := ⟨[1549, 32177], [⟨511,1,1,.second,.plus,9⟩,⟨527,1,511,.first,.reverseMinus,4⟩,⟨1549,511,527,.first,.reverseMinus,1⟩,⟨32177,511,527,.first,.plus,6⟩]⟩
theorem Q15Bank14_16_min : optimal Q15Bank14_16 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    1549 32177 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank16_17 : Entry := ⟨[1781, 16287], [⟨255,1,1,.second,.plus,8⟩,⟨509,1,255,.second,.plus,1⟩,⟨16287,1,509,.second,.plus,5⟩,⟨1781,255,509,.second,.plus,2⟩]⟩
theorem Q15Bank16_17_min : optimal Q15Bank16_17 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    1781 16287 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank16_30 : Entry := ⟨[1819, 1835], [⟨7,1,1,.second,.plus,3⟩,⟨27,1,7,.second,.plus,2⟩,⟨1819,7,27,.first,.reverseMinus,8⟩,⟨1835,1,1819,.first,.reverseMinus,4⟩]⟩
theorem Q15Bank16_30_min : optimal Q15Bank16_30 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    1819 1835 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank18_0 : Entry := ⟨[1975, 7177], [⟨9,1,1,.second,.reverseMinus,3⟩,⟨2039,1,9,.first,.plus,11⟩,⟨1975,1,2039,.first,.minus,6⟩,⟨7177,9,2039,.first,.plus,10⟩]⟩
theorem Q15Bank18_0_min : optimal Q15Bank18_0 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    1975 7177 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank19_5 : Entry := ⟨[2109, 32701], [⟨17,1,1,.second,.reverseMinus,4⟩,⟨67,1,17,.second,.plus,2⟩,⟨32701,1,67,.first,.plus,15⟩,⟨2109,17,67,.first,.plus,7⟩]⟩
theorem Q15Bank19_5_min : optimal Q15Bank19_5 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    2109 32701 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank20_0 : Entry := ⟨[2311, 16343], [⟨33,1,1,.second,.reverseMinus,5⟩,⟨2047,1,1,.second,.plus,11⟩,⟨16343,33,2047,.second,.plus,3⟩,⟨2311,33,2047,.first,.reverseMinus,3⟩]⟩
theorem Q15Bank20_0_min : optimal Q15Bank20_0 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    2311 16343 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank23_3 : Entry := ⟨[2961, 16317], [⟨63,1,1,.second,.plus,6⟩,⟨189,63,63,.second,.plus,2⟩,⟨2961,63,189,.second,.plus,4⟩,⟨16317,63,189,.first,.reverseMinus,8⟩]⟩
theorem Q15Bank23_3_min : optimal Q15Bank23_3 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    2961 16317 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank24_17 : Entry := ⟨[3311, 4075], [⟨255,1,1,.second,.plus,8⟩,⟨191,1,255,.first,.minus,6⟩,⟨3311,255,191,.second,.reverseMinus,4⟩,⟨4075,191,3311,.first,.reverseMinus,2⟩]⟩
theorem Q15Bank24_17_min : optimal Q15Bank24_17 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    3311 4075 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank25_27 : Entry := ⟨[3561, 16287], [⟨511,1,1,.second,.plus,9⟩,⟨509,1,511,.first,.minus,1⟩,⟨16287,1,509,.second,.plus,5⟩,⟨3561,511,509,.second,.plus,3⟩]⟩
theorem Q15Bank25_27_min : optimal Q15Bank25_27 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    3561 16287 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank28_7 : Entry := ⟨[3951, 4321], [⟨17,1,1,.second,.reverseMinus,4⟩,⟨31,1,1,.second,.plus,5⟩,⟨3951,17,31,.second,.plus,7⟩,⟨4321,17,31,.first,.plus,8⟩]⟩
theorem Q15Bank28_7_min : optimal Q15Bank28_7 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    3951 4321 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank29_3 : Entry := ⟨[4047, 5057], [⟨7,1,1,.second,.plus,3⟩,⟨505,1,7,.first,.plus,9⟩,⟨4047,7,505,.second,.reverseMinus,3⟩,⟨5057,505,4047,.first,.reverseMinus,1⟩]⟩
theorem Q15Bank29_3_min : optimal Q15Bank29_3 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    4047 5057 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank29_8 : Entry := ⟨[4061, 32515], [⟨3,1,1,.second,.plus,2⟩,⟨127,1,1,.second,.plus,7⟩,⟨4061,3,127,.second,.plus,5⟩,⟨32515,3,127,.second,.reverseMinus,8⟩]⟩
theorem Q15Bank29_8_min : optimal Q15Bank29_8 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    4061 32515 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank39_15 : Entry := ⟨[7103, 8163], [⟨33,1,1,.second,.reverseMinus,5⟩,⟨8159,1,33,.first,.plus,13⟩,⟨8163,1,8159,.first,.reverseMinus,2⟩,⟨7103,33,8159,.first,.minus,5⟩]⟩
theorem Q15Bank39_15_min : optimal Q15Bank39_15 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    7103 8163 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank49_31 : Entry := ⟨[11261, 11901], [⟨3,1,1,.second,.plus,2⟩,⟨12285,3,3,.second,.plus,12⟩,⟨11261,1,12285,.first,.minus,10⟩,⟨11901,3,12285,.first,.minus,7⟩]⟩
theorem Q15Bank49_31_min : optimal Q15Bank49_31 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    11261 11901 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank50_1 : Entry := ⟨[11275, 15383], [⟨1025,1,1,.second,.reverseMinus,10⟩,⟨15375,1025,1025,.second,.plus,4⟩,⟨15383,1,15375,.first,.reverseMinus,3⟩,⟨11275,1025,15375,.first,.minus,2⟩]⟩
theorem Q15Bank50_1_min : optimal Q15Bank50_1 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    11275 15383 rfl (by decide) (by decide +kernel) (by decide +kernel)
def Q15Bank56_5 : Entry := ⟨[14191, 29535], [⟨129,1,1,.second,.reverseMinus,7⟩,⟨895,1,129,.first,.plus,10⟩,⟨14191,129,895,.second,.plus,4⟩,⟨29535,895,895,.second,.reverseMinus,5⟩]⟩
theorem Q15Bank56_5_min : optimal Q15Bank56_5 :=
  pair_spec 17 first forbidden (by decide) screened _ (by decide +kernel) rfl
    14191 29535 rfl (by decide) (by decide +kernel) (by decide +kernel)
def FourLower : List Entry := [Q15Bank00_20, Q15Bank02_26, Q15Bank03_14, Q15Bank03_24, Q15Bank04_17, Q15Bank04_18, Q15Bank04_19, Q15Bank04_24, Q15Bank05_3, Q15Bank05_16, Q15Bank06_4, Q15Bank06_5, Q15Bank06_20, Q15Bank06_29, Q15Bank07_28, Q15Bank08_2, Q15Bank08_3, Q15Bank08_22, Q15Bank08_24, Q15Bank08_25, Q15Bank09_0, Q15Bank09_1, Q15Bank09_2, Q15Bank09_4, Q15Bank09_13, Q15Bank10_7, Q15Bank12_29, Q15Bank13_29, Q15Bank14_16, Q15Bank16_17, Q15Bank16_30, Q15Bank18_0, Q15Bank19_5, Q15Bank20_0, Q15Bank23_3, Q15Bank24_17, Q15Bank25_27, Q15Bank28_7, Q15Bank29_3, Q15Bank29_8, Q15Bank39_15, Q15Bank49_31, Q15Bank50_1, Q15Bank56_5]
theorem FourLower_optimal : ∀ e ∈ FourLower, optimal e := by
  intro e h
  simp only [FourLower,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Q15Bank00_20_min
  · exact Q15Bank02_26_min
  · exact Q15Bank03_14_min
  · exact Q15Bank03_24_min
  · exact Q15Bank04_17_min
  · exact Q15Bank04_18_min
  · exact Q15Bank04_19_min
  · exact Q15Bank04_24_min
  · exact Q15Bank05_3_min
  · exact Q15Bank05_16_min
  · exact Q15Bank06_4_min
  · exact Q15Bank06_5_min
  · exact Q15Bank06_20_min
  · exact Q15Bank06_29_min
  · exact Q15Bank07_28_min
  · exact Q15Bank08_2_min
  · exact Q15Bank08_3_min
  · exact Q15Bank08_22_min
  · exact Q15Bank08_24_min
  · exact Q15Bank08_25_min
  · exact Q15Bank09_0_min
  · exact Q15Bank09_1_min
  · exact Q15Bank09_2_min
  · exact Q15Bank09_4_min
  · exact Q15Bank09_13_min
  · exact Q15Bank10_7_min
  · exact Q15Bank12_29_min
  · exact Q15Bank13_29_min
  · exact Q15Bank14_16_min
  · exact Q15Bank16_17_min
  · exact Q15Bank16_30_min
  · exact Q15Bank18_0_min
  · exact Q15Bank19_5_min
  · exact Q15Bank20_0_min
  · exact Q15Bank23_3_min
  · exact Q15Bank24_17_min
  · exact Q15Bank25_27_min
  · exact Q15Bank28_7_min
  · exact Q15Bank29_3_min
  · exact Q15Bank29_8_min
  · exact Q15Bank39_15_min
  · exact Q15Bank49_31_min
  · exact Q15Bank50_1_min
  · exact Q15Bank56_5_min
#print axioms FourLower_optimal
end DSPLower
