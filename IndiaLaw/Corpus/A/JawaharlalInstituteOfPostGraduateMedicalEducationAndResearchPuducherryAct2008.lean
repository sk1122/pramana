import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.JawaharlalInstituteOfPostGraduateMedicalEducationAndResearchPuducherryAct2008
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("11", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("12", ["", "(a)", "(b)"]),
    ("13", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(f)(i)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(q)"]),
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
    ("28", ["(1)", "(2)", "(3)"]),
    ("29", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)"]),
    ("30", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(d)(i)", "(1)(d)(ii)", "(1)(d)(iii)", "(1)(d)(iv)", "(1)(d)(v)", "(1)(e)", "(1)(f)", "(2)"]),
    ("31", [""]),
    ("32", ["(1)", "(2)"])]


/-- Jawaharlal Institute of Post Graduate Medical Education and Research Puducherry Act, 2008: every section's subdivision paths. Source: India Code the-jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008. -/
def index : ActIndex := {
  id := "jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", title := "Jawaharlal Institute of Post Graduate Medical Education and Research Puducherry Act, 2008",
  sections := s1}

theorem section_count : index.sections.length = 32 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.JawaharlalInstituteOfPostGraduateMedicalEducationAndResearchPuducherryAct2008
