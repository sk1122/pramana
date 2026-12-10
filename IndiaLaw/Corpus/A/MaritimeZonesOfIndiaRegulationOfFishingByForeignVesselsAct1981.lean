import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MaritimeZonesOfIndiaRegulationOfFishingByForeignVesselsAct1981
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(c)", "(d)", "(e)", "(e)(i)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)"]),
    ("3", ["", "(a)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(6)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(6)", "(7)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(b)(ii)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(5)"]),
    ("10", ["", "(a)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", ["", "(a)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(2)(a)"]),
    ("18", [""]),
    ("19", ["(1)", "(2)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", ["(1)", "(2)"]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)", "(4)"]),
    ("26", ["(1)", "(2)", "(2)(i)"])]


/-- Maritime Zones of India Regulation of Fishing by Foreign Vessels Act, 1981: every section's subdivision paths. Source: India Code the-maritime-zones-of-india-regulation-of-fishing-by-foreign-vessels-act-1981. -/
def index : ActIndex := {
  id := "maritime-zones-of-india-regulation-of-fishing-by-foreign-vessels-act-1981", title := "Maritime Zones of India Regulation of Fishing by Foreign Vessels Act, 1981",
  sections := s1}

theorem section_count : index.sections.length = 26 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MaritimeZonesOfIndiaRegulationOfFishingByForeignVesselsAct1981
