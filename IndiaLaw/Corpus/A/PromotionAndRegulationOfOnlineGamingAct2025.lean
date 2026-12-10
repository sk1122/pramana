import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PromotionAndRegulationOfOnlineGamingAct2025
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(c)(i)", "(1)(c)(ii)", "(1)(c)(iii)", "(1)(c)(iv)", "(1)(c)(v)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(i)(i)", "(1)(i)(ii)", "(1)(i)(iii)", "(1)(j)", "(1)(k)", "(1)(k)(i)", "(1)(k)(ii)", "(1)(k)(iii)", "(1)(k)(iv)", "(1)(k)(v)", "(1)(k)(vi)", "(1)(l)", "(1)(m)", "(2)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("5", ["(1)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)", "(4)(f)", "(4)(g)", "(4)(h)", "(5)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)", "(3)(a)(i)#2", "(3)(a)(ii)"]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("20", ["(1)", "(2)", "(3)"])]


/-- Promotion and Regulation of Online Gaming Act, 2025: every section's subdivision paths. Source: India Code the-promotion-and-regulation-of-online-gaming-act-2025. -/
def index : ActIndex := {
  id := "promotion-and-regulation-of-online-gaming-act-2025", title := "Promotion and Regulation of Online Gaming Act, 2025",
  sections := s1}

theorem section_count : index.sections.length = 20 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PromotionAndRegulationOfOnlineGamingAct2025
