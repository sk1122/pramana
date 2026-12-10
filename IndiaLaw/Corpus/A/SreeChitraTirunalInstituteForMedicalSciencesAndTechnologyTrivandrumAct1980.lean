import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SreeChitraTirunalInstituteForMedicalSciencesAndTechnologyTrivandrumAct1980
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("4", [""]),
    ("5", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("11", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("12", ["", "(a)", "(b)"]),
    ("13", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(f)(i)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(3)", "(4)"]),
    ("19", [""]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(m)"]),
    ("32", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(2)"]),
    ("33", [""])]


/-- Sree Chitra Tirunal Institute for Medical Sciences and Technology Trivandrum Act, 1980: every section's subdivision paths. Source: India Code the-sree-chitra-tirunal-institute-for-medical-sciences-and-technology-trivandrum-act-1980. -/
def index : ActIndex := {
  id := "sree-chitra-tirunal-institute-for-medical-sciences-and-technology-trivandrum-act-1980", title := "Sree Chitra Tirunal Institute for Medical Sciences and Technology Trivandrum Act, 1980",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SreeChitraTirunalInstituteForMedicalSciencesAndTechnologyTrivandrumAct1980
