import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralIndustrialSecurityForceAct1968
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(aa)", "(1)(ab)", "(1)(ac)", "(1)(b)", "(1)(c)", "(1)(c)(i)", "(1)(ca)", "(1)(cb)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(g)(i)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("9", ["(1)", "(2)", "(2A)", "(2B)", "(3)"]),
    ("10", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(g)", "(h)"]),
    ("11", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(2)"]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", ["(1)", "(1)(i)", "(1)(ii)", "(2)", "(3)"]),
    ("14A", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)"]),
    ("15A", ["(1)", "(1)(a)", "(2)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", ["(1)", "(2)", "(2A)", "(2A)(i)", "(3)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(3)"]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(gg)", "(2)(ggg)", "(2)(gggg)", "(2)(h)", "(2)(hh)", "(3)"])]


/-- Central Industrial Security Force Act, 1968: every section's subdivision paths. Source: India Code the-central-industrial-security-force-act-1968. -/
def index : ActIndex := {
  id := "central-industrial-security-force-act-1968", title := "Central Industrial Security Force Act, 1968",
  sections := s1}

theorem section_count : index.sections.length = 24 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralIndustrialSecurityForceAct1968
