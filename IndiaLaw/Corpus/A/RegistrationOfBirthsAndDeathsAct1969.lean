import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RegistrationOfBirthsAndDeathsAct1969
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(aa)", "(1)(ab)", "(1)(b)", "(1)(ba)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(2)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(5)(e)", "(5)(f)", "(5)(g)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(i)", "(5)(ii)"]),
    ("8", ["(1)", "(1)(a)", "(1)(aa)", "(1)(ab)", "(1)(ac)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(da)", "(1)(db)", "(1)(dc)", "(1)(e)", "(1)(f)", "(2)"]),
    ("9", [""]),
    ("10", ["(1)", "(1)(i)", "(2)", "(3)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(3)", "(3A)", "(4)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["", "(1)", "(2)"]),
    ("17", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)"]),
    ("18", [""]),
    ("19", ["(1)", "(2)"]),
    ("20", ["(1)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(1)(a)", "(1A)", "(1A)(a)", "(2)", "(3)", "(4)", "(4A)", "(5)"]),
    ("24", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("25", [""]),
    ("25A", ["(1)", "(1)(i)", "(2)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", ["(1)", "(2)"]),
    ("29", [""]),
    ("30", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(ga)", "(2)(gb)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(3)"]),
    ("31", ["(1)", "(2)"]),
    ("32", [""])]


/-- Registration of Births and Deaths Act, 1969: every section's subdivision paths. Source: India Code the-registration-of-births-and-deaths-act-1969. -/
def index : ActIndex := {
  id := "registration-of-births-and-deaths-act-1969", title := "Registration of Births and Deaths Act, 1969",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RegistrationOfBirthsAndDeathsAct1969
