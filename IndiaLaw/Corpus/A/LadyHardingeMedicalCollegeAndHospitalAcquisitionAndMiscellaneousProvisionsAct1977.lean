import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LadyHardingeMedicalCollegeAndHospitalAcquisitionAndMiscellaneousProvisionsAct1977
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)", "(4)"]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("14", ["", "(a)"]),
    ("15", ["(1)", "(2)", "(2)(a)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)"])]


/-- Lady Hardinge Medical College and Hospital Acquisition and Miscellaneous Provisions Act, 1977: every section's subdivision paths. Source: India Code the-lady-hardinge-medical-college-and-hospital-acquisition-and-miscellaneous-provisions-act-1977. -/
def index : ActIndex := {
  id := "lady-hardinge-medical-college-and-hospital-acquisition-and-miscellaneous-provisions-act-1977", title := "Lady Hardinge Medical College and Hospital Acquisition and Miscellaneous Provisions Act, 1977",
  sections := s1}

theorem section_count : index.sections.length = 19 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LadyHardingeMedicalCollegeAndHospitalAcquisitionAndMiscellaneousProvisionsAct1977
