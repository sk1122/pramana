import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TerritorialWatersContinentalShelfExclusiveEconomicZoneAndOtherMaritimeZonesAct1976
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(2)", "(3)", "(4)"]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(5)", "(5)(a)"]),
    ("6", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)", "(5)", "(5)(a)", "(5)(a)(i)", "(6)", "(6)(a)", "(7)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(5)", "(6)", "(6)(a)", "(6)(a)(i)", "(7)", "(7)(a)", "(8)", "(9)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(2)(a)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)", "(4)"]),
    ("16", ["(1)", "(1)(a)", "(1)(b)", "(2)"])]


/-- Territorial Waters Continental Shelf Exclusive Economic Zone and Other Maritime Zones Act, 1976: every section's subdivision paths. Source: India Code the-territorial-waters-continental-shelf-exclusive-economic-zone-and-other-maritime-zones-act-1976. -/
def index : ActIndex := {
  id := "territorial-waters-continental-shelf-exclusive-economic-zone-and-other-maritime-zones-act-1976", title := "Territorial Waters Continental Shelf Exclusive Economic Zone and Other Maritime Zones Act, 1976",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TerritorialWatersContinentalShelfExclusiveEconomicZoneAndOtherMaritimeZonesAct1976
