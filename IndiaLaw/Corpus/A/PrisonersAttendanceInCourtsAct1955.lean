import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PrisonersAttendanceInCourtsAct1955
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(c)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("5", [""]),
    ("6", ["", "(a)", "(a)(i)"]),
    ("7", ["", "(a)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"]),
    ("10", ["(1)", "(2)"])]


/-- Prisoners Attendance in Courts Act, 1955: every section's subdivision paths. Source: India Code the-prisoners-attendance-in-courts-act-1955. -/
def index : ActIndex := {
  id := "prisoners-attendance-in-courts-act-1955", title := "Prisoners Attendance in Courts Act, 1955",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PrisonersAttendanceInCourtsAct1955
