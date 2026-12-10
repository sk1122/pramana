import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SexualHarassmentOfWomenAtWorkplacePreventionProhibitionAndRedressalAct2013
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(a)(i)", "(a)(ii)", "(b)", "(b)(i)", "(b)(ii)", "(c)", "(d)", "(e)", "(f)", "(g)", "(g)(i)", "(g)(ii)", "(g)(iii)", "(g)(iv)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(n)(i)", "(o)", "(o)(i)", "(o)(ii)", "(o)(iii)", "(o)(iv)", "(o)(v)", "(o)(vi)", "(p)"]),
    ("3", ["(1)", "(2)", "(2)(i)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(4)", "(5)", "(5)(a)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(3)", "(3)(a)", "(4)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)", "(3)", "(4)"]),
    ("11", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)"]),
    ("12", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("13", ["(1)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(4)"]),
    ("14", ["(1)", "(2)"]),
    ("15", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(2)"]),
    ("19", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("20", ["", "(a)", "(b)"]),
    ("21", ["(1)", "(2)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["", "(a)", "(b)"]),
    ("25", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("26", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(i)", "(2)(ii)"]),
    ("27", ["(1)", "(2)", "(3)"]),
    ("28", [""]),
    ("29", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(3)", "(4)"]),
    ("30", ["(1)", "(2)"])]


/-- Sexual Harassment of Women At Workplace Prevention Prohibition and Redressal Act, 2013: every section's subdivision paths. Source: India Code the-sexual-harassment-of-women-at-workplace-prevention-prohibition-and-redressal-act-2013. -/
def index : ActIndex := {
  id := "sexual-harassment-of-women-at-workplace-prevention-prohibition-and-redressal-act-2013", title := "Sexual Harassment of Women At Workplace Prevention Prohibition and Redressal Act, 2013",
  sections := s1}

theorem section_count : index.sections.length = 30 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SexualHarassmentOfWomenAtWorkplacePreventionProhibitionAndRedressalAct2013
