import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ScheduledCastesAndTheScheduledTribesPreventionOfAtrocitiesAct1989
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(bb)", "(1)(bc)", "(1)(bc)(i)", "(1)(bd)", "(1)(be)", "(1)(bf)", "(1)(bg)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(ea)", "(1)(eb)", "(1)(ec)", "(1)(ed)", "(1)(f)", "(2)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(1)(p)", "(1)(q)", "(1)(r)", "(1)(s)", "(1)(t)", "(1)(u)", "(1)(v)", "(1)(w)", "(1)(w)(i)", "(1)(w)(ii)", "(1)(x)", "(1)(y)", "(1)(z)", "(1)(za)", "(1)(zb)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(2)(va)", "(2)(va)(vi)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", ["", "(a)", "(b)", "(c)"]),
    ("9", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("14A", ["(1)", "(2)", "(3)", "(4)"]),
    ("15", ["(1)", "(2)"]),
    ("15A", ["(1)", "(2)", "(3)", "(4)", "(6)", "(6)(a)", "(6)(b)", "(6)(c)", "(7)", "(8)", "(8)(a)", "(8)(b)", "(8)(c)", "(9)", "(10)", "(11)", "(11)(a)", "(11)(b)", "(11)(c)", "(11)(d)", "(11)(e)", "(11)(f)", "(11)(g)", "(11)(h)", "(11)(i)", "(11)(j)", "(11)(k)", "(11)(l)", "(11)(m)", "(11)(n)", "(12)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", [""]),
    ("18A", ["(1)", "(1)(a)", "(2)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(2)(vi)", "(2)(vii)", "(3)", "(4)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)"])]


/-- Scheduled Castes and the Scheduled Tribes Prevention of Atrocities Act, 1989: every section's subdivision paths. Source: India Code the-scheduled-castes-and-the-scheduled-tribes-prevention-of-atrocities-act-1989. -/
def index : ActIndex := {
  id := "scheduled-castes-and-the-scheduled-tribes-prevention-of-atrocities-act-1989", title := "Scheduled Castes and the Scheduled Tribes Prevention of Atrocities Act, 1989",
  sections := s1}

theorem section_count : index.sections.length = 26 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["15A"] := by decide +kernel

end IndiaLaw.Corpus.A.ScheduledCastesAndTheScheduledTribesPreventionOfAtrocitiesAct1989
