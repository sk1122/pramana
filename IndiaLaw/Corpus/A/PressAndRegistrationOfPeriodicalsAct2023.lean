import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PressAndRegistrationOfPeriodicalsAct2023
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(q)"]),
    ("3", [""]),
    ("4", ["(a)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)"]),
    ("6", ["", "(a)", "(b)", "(c)", "(d)", "(f)", "(g)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(3)", "(4)", "(5)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)", "(4)", "(4)(a)", "(5)", "(6)", "(7)", "(8)"]),
    ("12", ["", "(2)"]),
    ("13", [""]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("15", ["(1)", "(2)", "(3)", "(4)"]),
    ("16", ["(1)", "(2)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)", "(4)"]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)", "(3)(i)", "(3)(ii)", "(3)(ii)(a)", "(3)(ii)(b)", "(3)(ii)(c)", "(3)(ii)(d)", "(3)(ii)(e)", "(3)(ii)(f)"])]


/-- Press and Registration of Periodicals Act, 2023: every section's subdivision paths. Source: India Code the-press-and-registration-of-periodicals-act-2023. -/
def index : ActIndex := {
  id := "press-and-registration-of-periodicals-act-2023", title := "Press and Registration of Periodicals Act, 2023",
  sections := s1}

theorem section_count : index.sections.length = 22 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["4", "9", "12"] := by decide +kernel

end IndiaLaw.Corpus.A.PressAndRegistrationOfPeriodicalsAct2023
