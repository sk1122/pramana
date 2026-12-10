import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HumanImmunodeficiencyVirusAndAcquiredImmuneDeficiencySyndromePreventionAndControlAct2017
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(d)(i)", "(d)(i)#2", "(d)(ii)", "(d)(iii)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(l)(i)", "(l)(ii)", "(l)(iii)", "(m)", "(n)", "(o)", "(p)", "(q)", "(r)", "(s)", "(s)(i)", "(t)", "(u)", "(u)(i)", "(u)(ii)", "(u)(iii)", "(u)(iv)", "(u)(v)", "(u)(vi)", "(u)(vii)", "(v)", "(a)#2", "(b)#2", "(b)(i)", "(b)(ii)", "(b)(i)#2", "(b)(ii)#2", "(b)(iii)", "(w)", "(x)"]),
    ("3", ["", "(a)", "(a)(i)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(2)"]),
    ("6", ["", "(a)", "(b)", "(c)"]),
    ("7", [""]),
    ("8", ["(1)", "(1)(i)", "(1)(ii)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("9", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(2)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", ["", "(i)", "(i)(a)", "(c)"]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", ["", "(i)", "(ii)", "(iii)"]),
    ("23", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("24", ["(1)", "(2)", "(3)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)"]),
    ("32", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("33", ["(1)", "(2)", "(3)"]),
    ("34", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("35", [""]),
    ("36", [""]),
    ("37", [""]),
    ("38", [""]),
    ("39", [""]),
    ("40", ["", "(a)", "(b)", "(c)"]),
    ("41", [""]),
    ("42", [""]),
    ("43", [""]),
    ("44", [""]),
    ("45", [""]),
    ("46", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)"]),
    ("47", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("48", [""]),
    ("49", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("50", ["(1)", "(2)"])]


/-- Human Immunodeficiency Virus and Acquired Immune Deficiency Syndrome Prevention and Control Act, 2017: every section's subdivision paths. Source: India Code the-human-immunodeficiency-virus-and-acquired-immune-deficiency-syndrome-prevention-and-control-act-2017. -/
def index : ActIndex := {
  id := "human-immunodeficiency-virus-and-acquired-immune-deficiency-syndrome-prevention-and-control-act-2017", title := "Human Immunodeficiency Virus and Acquired Immune Deficiency Syndrome Prevention and Control Act, 2017",
  sections := s1}

theorem section_count : index.sections.length = 50 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HumanImmunodeficiencyVirusAndAcquiredImmuneDeficiencySyndromePreventionAndControlAct2017
