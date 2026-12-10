import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TransgenderPersonsProtectionOfRightsAct2019
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(aa)", "(b)", "(b)(i)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(j)", "(j)(i)", "(a)#2", "(b)#2", "(c)#2", "(d)#2", "(e)#2"]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("4", ["(1)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)", "(4)"]),
    ("7", ["(1)", "(1A)", "(2)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("16", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)"]),
    ("17", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("18", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(f)", "(f)(i)", "(g)", "(g)(i)", "(g)(i)#2"]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(f)", "(2)(g)", "(3)", "(4)"]),
    ("23", ["(1)", "(2)"])]


/-- Transgender Persons Protection of Rights Act, 2019: every section's subdivision paths. Source: India Code the-transgender-persons-protection-of-rights-act-2019. -/
def index : ActIndex := {
  id := "transgender-persons-protection-of-rights-act-2019", title := "Transgender Persons Protection of Rights Act, 2019",
  sections := s1}

theorem section_count : index.sections.length = 23 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TransgenderPersonsProtectionOfRightsAct2019
