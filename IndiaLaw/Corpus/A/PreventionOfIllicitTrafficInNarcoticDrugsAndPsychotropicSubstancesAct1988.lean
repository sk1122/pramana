import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PreventionOfIllicitTrafficInNarcoticDrugsAndPsychotropicSubstancesAct1988
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(e)(ii)", "(e)(iii)", "(e)(iv)", "(f)", "(g)", "(h)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", [""]),
    ("5", ["", "(a)"]),
    ("6", ["", "(a)", "(a)(i)", "(b)"]),
    ("7", ["", "(a)"]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("9", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("10", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iv)", "(1)(v)", "(1)(v)(a)", "(1)(v)(b)", "(1)(v)(c)", "(1)(v)(d)", "(1)(v)(e)", "(1)(vi)", "(2)", "(2)(i)", "(2)(ii)", "(2)(ii)(a)", "(2)(ii)(b)", "(2)(iii)"]),
    ("11", [""]),
    ("12", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(2)(i)"])]


/-- Prevention of Illicit Traffic in Narcotic Drugs and Psychotropic Substances Act, 1988: every section's subdivision paths. Source: India Code the-prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988. -/
def index : ActIndex := {
  id := "prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", title := "Prevention of Illicit Traffic in Narcotic Drugs and Psychotropic Substances Act, 1988",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PreventionOfIllicitTrafficInNarcoticDrugsAndPsychotropicSubstancesAct1988
