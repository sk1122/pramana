import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CoalMinesProvidentFundAndMiscellaneousProvisionsAct1948
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(a)", "(aa)", "(b)", "(b)(i)", "(b)(ii)", "(b)(iii)", "(b)(iv)", "(b)(v)", "(b)(vi)", "(b)(vii)", "(b)(viii)", "(b)(ix)", "(b)(x)", "(b)(xi)", "(b)(xii)", "(b)(xiii)", "(c)", "(d)", "(f)", "(fa)", "(fb)", "(fb)(i)", "(j)"]),
    ("3", ["(1)", "(1A)", "(2)"]),
    ("3A", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)", "(4)"]),
    ("3B", [""]),
    ("3C", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("3D", ["(1)", "(2)", "(3)", "(1)#2", "(1)(a)", "(2)#2", "(2)(a)", "(2)(b)", "(2)(c)", "(3)#2", "(4)", "(5)"]),
    ("3F", [""]),
    ("3G", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(5)", "(6)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", [""]),
    ("7", [""]),
    ("7A", [""]),
    ("7B", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)", "(4)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)"]),
    ("9A", [""]),
    ("9B", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2A)", "(2B)", "(3)"]),
    ("10A", [""]),
    ("10B", ["(1)", "(1)(a)", "(2)"]),
    ("10C", ["(1)", "(2)"]),
    ("10D", ["(1)", "(2)", "(3)", "(4)"]),
    ("10E", ["(1)", "(2)", "(3)"]),
    ("10F", [""]),
    ("11", [""]),
    ("11A", [""]),
    ("11B", [""]),
    ("11C", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(4)(a)", "(4)(b)", "(5)"]),
    ("11D", [""]),
    ("11E", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("12", ["(1)", "(2)"])]


/-- Coal Mines Provident Fund and Miscellaneous Provisions Act, 1948: every section's subdivision paths. Source: India Code the-coal-mines-provident-fund-and-miscellaneous-provisions-act-1948. -/
def index : ActIndex := {
  id := "coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", title := "Coal Mines Provident Fund and Miscellaneous Provisions Act, 1948",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["3A", "3G"] := by decide +kernel

end IndiaLaw.Corpus.A.CoalMinesProvidentFundAndMiscellaneousProvisionsAct1948
