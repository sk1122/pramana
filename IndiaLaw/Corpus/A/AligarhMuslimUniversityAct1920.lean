import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AligarhMuslimUniversityAct1920
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(hh)", "(hh)(i)", "(k)"]),
    ("3", [""]),
    ("4", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)"]),
    ("5", ["", "(b)", "(c)"]),
    ("12", ["", "(a)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(2)", "(2A)", "(2B)", "(2C)", "(3)", "(5)", "(6)", "(7)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["", "(1)", "(3C)", "(3D)", "(3E)", "(1)#2", "(2)", "(3)", "(1)#3", "(1)#4", "(2)#2", "(3)#2", "(4)"]),
    ("20", [""]),
    ("20A", ["(1)", "(2)", "(1)#2", "(2)#2"]),
    ("21", [""]),
    ("22", ["", "(1)", "(3B)"]),
    ("23", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)"]),
    ("24", [""]),
    ("25", ["(1)", "(2)"]),
    ("26", [""]),
    ("26A", [""]),
    ("27", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("28", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("29", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(1)(p)", "(2)", "(2)(i)", "(3)", "(5)", "(6)"]),
    ("31", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)", "(5)"]),
    ("33", ["(1)", "(3)"]),
    ("34", ["(1)", "(2)", "(3)"]),
    ("35", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("36", ["(1)", "(2)"]),
    ("36A", ["(1)", "(2)"]),
    ("36B", [""]),
    ("37", ["(1)", "(2)"]),
    ("38", [""]),
    ("39", [""]),
    ("40", [""]),
    ("41", [""])]


/-- Aligarh Muslim University Act, 1920: every section's subdivision paths. Source: India Code the-aligarh-muslim-university-act-1920. -/
def index : ActIndex := {
  id := "aligarh-muslim-university-act-1920", title := "Aligarh Muslim University Act, 1920",
  sections := s1}

theorem section_count : index.sections.length = 37 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["16", "29", "33"] := by decide +kernel

end IndiaLaw.Corpus.A.AligarhMuslimUniversityAct1920
