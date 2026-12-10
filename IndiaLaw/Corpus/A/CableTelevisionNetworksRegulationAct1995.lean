import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CableTelevisionNetworksRegulationAct1995
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(a)(i)", "(ai)", "(aii)", "(aiii)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(e)(ii)", "(e)(iii)", "(ei)", "(f)", "(g)", "(g)(i)", "(g)(ii)", "(gi)", "(gi)(i)", "(gi)(ii)", "(gi)(iii)", "(gi)(iv)", "(gi)(v)", "(h)", "(i)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("4A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(8)(a)", "(8)(b)", "(8)(c)", "(8)(d)", "(8)(e)", "(8)(f)"]),
    ("4B", ["(1)", "(2)", "(2)(a)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", [""]),
    ("10A", ["(1)", "(2)", "(3)", "(4)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("17", ["(1)", "(2)", "(2)(a)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["", "(2)", "(2)(i)", "(3)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(aaa)", "(2)(aaaa)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(da)", "(2)(db)", "(2)(e)", "(3)"]),
    ("23", ["(1)", "(2)"])]


/-- Cable Television Networks Regulation Act, 1995: every section's subdivision paths. Source: India Code the-cable-television-networks-regulation-act-1995. -/
def index : ActIndex := {
  id := "cable-television-networks-regulation-act-1995", title := "Cable Television Networks Regulation Act, 1995",
  sections := s1}

theorem section_count : index.sections.length = 26 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["20"] := by decide +kernel

end IndiaLaw.Corpus.A.CableTelevisionNetworksRegulationAct1995
