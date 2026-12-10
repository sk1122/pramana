import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PublicPremisesEvictionOfUnauthorisedOccupantsAct1971
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(b)", "(c)", "(c)(i)", "(d)", "(e)", "(e)(i)", "(iiia)", "(iiia)(v)", "(iiia)(vi)", "(iiia)(i)", "(iiia)(i)#2", "(fa)", "(fa)(i)", "(g)"]),
    ("3", ["", "(a)"]),
    ("3A", [""]),
    ("3B", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("4", ["(1)", "(1A)", "(1B)", "(2)", "(2)(a)", "(2)(a)(i)", "(3)"]),
    ("5", ["(1)", "(2)"]),
    ("5A", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("5B", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("5C", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("6", ["(1)", "(1A)", "(1B)", "(2)", "(2A)"]),
    ("7", ["(1)", "(2)", "(2A)", "(3)", "(3A)", "(4)"]),
    ("8", ["", "(a)", "(b)", "(c)"]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(5)", "(6)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("11A", ["", "(i)", "(i)(a)", "(i)(b)", "(i)(c)", "(i)(d)", "(i)(e)", "(i)(f)"]),
    ("11B", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("12", [""]),
    ("13", ["(1)", "(1A)", "(2)"]),
    ("14", [""]),
    ("15", ["", "(a)", "(a)(i)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(ee)", "(2)(ea)", "(2)(eb)", "(2)(ec)", "(2)(f)", "(2)(g)", "(3)"]),
    ("19", [""]),
    ("20", ["", "(a)"])]


/-- Public Premises Eviction of Unauthorised Occupants Act, 1971: every section's subdivision paths. Source: India Code the-public-premises-eviction-of-unauthorised-occupants-act-1971. -/
def index : ActIndex := {
  id := "public-premises-eviction-of-unauthorised-occupants-act-1971", title := "Public Premises Eviction of Unauthorised Occupants Act, 1971",
  sections := s1}

theorem section_count : index.sections.length = 27 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PublicPremisesEvictionOfUnauthorisedOccupantsAct1971
