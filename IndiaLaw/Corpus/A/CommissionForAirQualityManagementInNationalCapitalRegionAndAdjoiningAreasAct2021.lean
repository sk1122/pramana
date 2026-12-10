import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CommissionForAirQualityManagementInNationalCapitalRegionAndAdjoiningAreasAct2021
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(2)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(3)(h)", "(4)", "(5)", "(6)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)", "(4)"]),
    ("11", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("12", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(2)(vi)", "(2)(vii)", "(2)(viii)", "(2)(ix)", "(2)(x)", "(2)(xi)", "(2)(xi)(a)", "(2)(i)#2", "(2)(ii)#2", "(2)(iii)#2", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(b)#2", "(2)(c)#2", "(2)(c)(i)", "(2)(c)(ii)", "(2)(c)(iii)", "(2)(c)(iv)", "(2)(d)#2", "(2)(d)(i)", "(5)", "(6)", "(6)(a)", "(6)(b)", "(6)(b)(i)", "(6)(b)(ii)", "(6)(b)(iii)", "(6)(c)", "(6)(c)(i)", "(6)(c)(ii)", "(6)(c)(iii)", "(6)(c)(iv)", "(6)(c)(v)", "(6)(c)(vi)", "(6)(c)(vii)", "(6)(d)", "(6)(d)(i)", "(6)(d)(ii)", "(6)(d)(iii)", "(6)(e)", "(6)(f)", "(6)(g)", "(6)(h)", "(6)(i)", "(6)(j)"]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(5)", "(6)", "(7)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(2)", "(3)", "(4)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)"]),
    ("26", ["", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("27", ["(1)", "(2)"]),
    ("28", ["", "(2)"]),
    ("29", ["(1)", "(2)"]),
    ("30", [""]),
    ("31", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"])]


/-- Commission for Air Quality Management in National Capital Region and Adjoining Areas Act, 2021: every section's subdivision paths. Source: India Code the-commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021. -/
def index : ActIndex := {
  id := "commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", title := "Commission for Air Quality Management in National Capital Region and Adjoining Areas Act, 2021",
  sections := s1}

theorem section_count : index.sections.length = 31 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["12", "26", "28"] := by decide +kernel

end IndiaLaw.Corpus.A.CommissionForAirQualityManagementInNationalCapitalRegionAndAdjoiningAreasAct2021
