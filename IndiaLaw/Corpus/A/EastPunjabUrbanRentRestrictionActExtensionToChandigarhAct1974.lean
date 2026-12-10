import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.EastPunjabUrbanRentRestrictionActExtensionToChandigarhAct1974
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(i)", "(ii)"]),
    ("8", ["", "(1)", "(2)"])]


/-- East Punjab Urban Rent Restriction Act Extension to Chandigarh Act, 1974: every section's subdivision paths. Source: India Code the-east-punjab-urban-rent-restriction-act-extension-to-chandigarh-act-1974. -/
def index : ActIndex := {
  id := "east-punjab-urban-rent-restriction-act-extension-to-chandigarh-act-1974", title := "East Punjab Urban Rent Restriction Act Extension to Chandigarh Act, 1974",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.EastPunjabUrbanRentRestrictionActExtensionToChandigarhAct1974
