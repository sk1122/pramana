import IndiaLaw.Index

namespace IndiaLaw

/-- Faults found by fixed checks of the text (tools/check.py). -/
def mechanicalFaults : List Fault := [
  { family := .wording, kind := "missing space", loc := ⟨"bnss", 34, "(1)(e)"⟩,
    words := "e), clauses (f) and (g) of section 326, 331or 332;",
    reason := "'331or' runs a number into a word", basis := .mechanical, fix := "331 or" },
  { family := .reference, kind := "wrong level word", loc := ⟨"bnss", 286, "(f)"⟩,
    words := "clause (i), clause (ii) or clause (iii) of sub-section (1) of section 283",
    reason := "as worded it names bnss s.283 at a level that does not exist; the provision meant is s.283(1)(b)(i)", basis := .proved, fix := "" }]

/-- As worded, "clause (i), clause (ii) or clause (iii) of sub-section (1) of section 283" names bnss s.283(1)(i), which does not exist;
    the provision meant, s.283(1)(b)(i), does. -/
theorem wrong_level_0 :
    (Loc.exists index ⟨"bnss", 283, "(1)(i)"⟩,
     Loc.exists index ⟨"bnss", 283, "(1)(b)(i)"⟩) = (false, true) := by decide +kernel

/-- As worded, "clause (i), clause (ii) or clause (iii) of sub-section (1) of section 283" names bnss s.283(1)(ii), which does not exist;
    the provision meant, s.283(1)(b)(ii), does. -/
theorem wrong_level_1 :
    (Loc.exists index ⟨"bnss", 283, "(1)(ii)"⟩,
     Loc.exists index ⟨"bnss", 283, "(1)(b)(ii)"⟩) = (false, true) := by decide +kernel

/-- As worded, "clause (i), clause (ii) or clause (iii) of sub-section (1) of section 283" names bnss s.283(1)(iii), which does not exist;
    the provision meant, s.283(1)(b)(iii), does. -/
theorem wrong_level_2 :
    (Loc.exists index ⟨"bnss", 283, "(1)(iii)"⟩,
     Loc.exists index ⟨"bnss", 283, "(1)(b)(iii)"⟩) = (false, true) := by decide +kernel

end IndiaLaw
