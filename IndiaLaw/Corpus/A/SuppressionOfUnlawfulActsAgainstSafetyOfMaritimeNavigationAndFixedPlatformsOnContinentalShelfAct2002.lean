import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SuppressionOfUnlawfulActsAgainstSafetyOfMaritimeNavigationAndFixedPlatformsOnContinentalShelfAct2002
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)", "(4)(a)", "(4)(b)", "(5)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(g)(i)", "(1)(g)(ii)", "(1)(g)(iii)", "(1)(g)(iv)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(a)(i)", "(4)(b)", "(5)", "(6)", "(7)", "(8)", "(8)(a)", "(8)(b)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(c)", "(1)(d)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["", "(a)", "(b)"]),
    ("14", ["(1)", "(2)"])]


/-- Suppression of Unlawful Acts Against Safety of Maritime Navigation and Fixed Platforms on Continental Shelf Act, 2002: every section's subdivision paths. Source: India Code the-suppression-of-unlawful-acts-against-safety-of-maritime-navigation-and-fixed-platforms-on-continental-shelf-act-2002. -/
def index : ActIndex := {
  id := "suppression-of-unlawful-acts-against-safety-of-maritime-navigation-and-fixed-platforms-on-continental-shelf-act-2002", title := "Suppression of Unlawful Acts Against Safety of Maritime Navigation and Fixed Platforms on Continental Shelf Act, 2002",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SuppressionOfUnlawfulActsAgainstSafetyOfMaritimeNavigationAndFixedPlatformsOnContinentalShelfAct2002
