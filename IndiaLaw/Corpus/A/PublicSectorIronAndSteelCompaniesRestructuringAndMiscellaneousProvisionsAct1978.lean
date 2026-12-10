import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PublicSectorIronAndSteelCompaniesRestructuringAndMiscellaneousProvisionsAct1978
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(c)(i)", "(1)(c)(ii)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(g)(i)", "(1)(g)(ii)", "(1)(g)(iii)", "(1)(g)(iv)", "(1)(h)", "(1)(i)", "(1)(i)(iii)", "(1)(i)(iv)", "(2)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["", "(a)"]),
    ("6", ["(1)", "(1)(a)", "(2)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2)(i)", "(3)", "(4)"]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(2)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(5)", "(6)", "(7)", "(7)(a)", "(7)(b)", "(7)(c)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(2)(i)"])]


/-- Public Sector Iron and Steel Companies Restructuring and Miscellaneous Provisions Act, 1978: every section's subdivision paths. Source: India Code the-public-sector-iron-and-steel-companies-restructuring-and-miscellaneous-provisions-act-1978. -/
def index : ActIndex := {
  id := "public-sector-iron-and-steel-companies-restructuring-and-miscellaneous-provisions-act-1978", title := "Public Sector Iron and Steel Companies Restructuring and Miscellaneous Provisions Act, 1978",
  sections := s1}

theorem section_count : index.sections.length = 27 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PublicSectorIronAndSteelCompaniesRestructuringAndMiscellaneousProvisionsAct1978
