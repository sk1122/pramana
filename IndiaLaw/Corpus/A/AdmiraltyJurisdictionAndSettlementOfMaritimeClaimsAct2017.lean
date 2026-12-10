import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AdmiraltyJurisdictionAndSettlementOfMaritimeClaimsAct2017
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(2)"]),
    ("3", [""]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(1)(p)", "(1)(q)", "(1)(r)", "(1)(s)", "(1)(t)", "(1)(u)", "(1)(v)", "(2)", "(3)", "(4)"]),
    ("5", ["(1)", "(1)(a)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(1)(i)", "(1)(i)(a)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("8", [""]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(4)(a)", "(4)(b)"]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)"]),
    ("11", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)"]),
    ("17", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(3)", "(4)"]),
    ("18", ["(1)", "(2)"])]


/-- Admiralty Jurisdiction and Settlement of Maritime Claims Act, 2017: every section's subdivision paths. Source: India Code the-admiralty-jurisdiction-and-settlement-of-maritime-claims-act-2017. -/
def index : ActIndex := {
  id := "admiralty-jurisdiction-and-settlement-of-maritime-claims-act-2017", title := "Admiralty Jurisdiction and Settlement of Maritime Claims Act, 2017",
  sections := s1}

theorem section_count : index.sections.length = 18 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AdmiraltyJurisdictionAndSettlementOfMaritimeClaimsAct2017
