import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HindCyclesLimitedAndSenRaleighLimitedNationalisationAct1980
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("5", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)"]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["", "(a)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", [""]),
    ("13", ["(1)", "(1)(a)", "(2)"]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(3)", "(4)"]),
    ("16", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", [""]),
    ("19", ["", "(a)", "(b)"]),
    ("20", ["(1)", "(2)"]),
    ("21", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(6)", "(7)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["", "(a)"]),
    ("27", ["", "(a)"]),
    ("27A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("28", [""]),
    ("29", ["(1)", "(2)"]),
    ("30", ["(1)", "(2)"]),
    ("31", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(ca)", "(2)(cb)", "(2)(d)", "(3)"]),
    ("32", [""]),
    ("33", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)", "(2)(a)(iii)", "(2)(a)(iv)", "(2)(a)#2", "(2)(a)#3", "(2)(a)#4", "(2)(a)#5", "(2)(a)(i)#2", "(2)(a)(ii)#2", "(2)(a)(iii)#2", "(2)(a)(i)#3", "(2)(a)(ii)#3", "(2)(a)(iii)#3", "(2)(a)#6"])]


/-- Hind Cycles Limited and Sen Raleigh Limited Nationalisation Act, 1980: every section's subdivision paths. Source: India Code the-hind-cycles-limited-and-sen-raleigh-limited-nationalisation-act-1980. -/
def index : ActIndex := {
  id := "hind-cycles-limited-and-sen-raleigh-limited-nationalisation-act-1980", title := "Hind Cycles Limited and Sen Raleigh Limited Nationalisation Act, 1980",
  sections := s1}

theorem section_count : index.sections.length = 34 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["9"] := by decide +kernel

end IndiaLaw.Corpus.A.HindCyclesLimitedAndSenRaleighLimitedNationalisationAct1980
