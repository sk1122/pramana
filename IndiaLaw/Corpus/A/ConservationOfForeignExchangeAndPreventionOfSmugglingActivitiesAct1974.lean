import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ConservationOfForeignExchangeAndPreventionOfSmugglingActivitiesAct1974
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("3", ["(1)", "(1)(i)", "(2)", "(3)"]),
    ("5", ["", "(a)"]),
    ("5A", ["", "(a)", "(a)(i)", "(b)"]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("8", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("9", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(ii)", "(1)(a)(iii)", "(1)(a)(iv)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)"]),
    ("10", [""]),
    ("10A", ["(1)", "(2)"]),
    ("11", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("12", ["(1)", "(1A)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("12A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6)(i)", "(6)(ii)"]),
    ("13", [""]),
    ("14", [""])]


/-- Conservation of Foreign Exchange and Prevention of Smuggling Activities Act, 1974: every section's subdivision paths. Source: India Code the-conservation-of-foreign-exchange-and-prevention-of-smuggling-activities-act-1974. -/
def index : ActIndex := {
  id := "conservation-of-foreign-exchange-and-prevention-of-smuggling-activities-act-1974", title := "Conservation of Foreign Exchange and Prevention of Smuggling Activities Act, 1974",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ConservationOfForeignExchangeAndPreventionOfSmugglingActivitiesAct1974
