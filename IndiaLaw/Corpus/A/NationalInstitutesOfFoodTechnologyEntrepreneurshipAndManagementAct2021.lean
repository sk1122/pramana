import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalInstitutesOfFoodTechnologyEntrepreneurshipAndManagementAct2021
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)"]),
    ("4", [""]),
    ("5", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(2)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)"]),
    ("10", ["", "(a)", "(b)"]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(j)", "(3)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(3)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", ["(1)", "(2)", "(3)", "(4)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)"]),
    ("21", [""]),
    ("22", ["", "(a)"]),
    ("23", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)"]),
    ("24", ["(1)", "(2)", "(3)", "(4)"]),
    ("25", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("26", ["(1)", "(2)", "(3)"]),
    ("27", ["(1)", "(2)", "(3)", "(4)"]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(j)"]),
    ("29", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("30", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("31", [""]),
    ("32", [""]),
    ("33", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("34", ["(1)", "(2)", "(3)", "(4)"]),
    ("35", ["(1)", "(2)"]),
    ("36", ["", "(a)"]),
    ("37", [""]),
    ("38", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("39", ["(1)", "(2)"]),
    ("40", ["(1)", "(2)"]),
    ("41", ["", "(a)", "(b)", "(b)(i)", "(b)(iii)", "(b)(iv)"])]


/-- National Institutes of Food Technology Entrepreneurship and Management Act, 2021: every section's subdivision paths. Source: India Code the-national-institutes-of-food-technology-entrepreneurship-and-management-act-2021. -/
def index : ActIndex := {
  id := "national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", title := "National Institutes of Food Technology Entrepreneurship and Management Act, 2021",
  sections := s1}

theorem section_count : index.sections.length = 40 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["16"] := by decide +kernel

end IndiaLaw.Corpus.A.NationalInstitutesOfFoodTechnologyEntrepreneurshipAndManagementAct2021
