import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ProtectionOfWomenFromDomesticViolenceAct2005
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(q)", "(r)", "(s)", "(t)"]),
    ("3", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(a)#2", "(a)(iv)", "(a)#3", "(b)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(2)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("11", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)"]),
    ("18", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("19", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("20", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", ["(1)", "(2)"]),
    ("26", ["(1)", "(2)", "(3)"]),
    ("27", ["(1)", "(1)(a)", "(2)"]),
    ("28", ["(1)", "(2)"]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)", "(3)"]),
    ("32", ["(1)", "(2)"]),
    ("33", [""]),
    ("34", [""]),
    ("35", [""]),
    ("36", [""]),
    ("37", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(3)", "(3)(i)"])]


/-- Protection of Women From Domestic Violence Act, 2005: every section's subdivision paths. Source: India Code the-protection-of-women-from-domestic-violence-act-2005. -/
def index : ActIndex := {
  id := "protection-of-women-from-domestic-violence-act-2005", title := "Protection of Women From Domestic Violence Act, 2005",
  sections := s1}

theorem section_count : index.sections.length = 37 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ProtectionOfWomenFromDomesticViolenceAct2005
