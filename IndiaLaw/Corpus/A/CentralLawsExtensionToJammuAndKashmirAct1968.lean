import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralLawsExtensionToJammuAndKashmirAct1968
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["", "(a)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(a)#2", "(2)(b)", "(2)(a)#3", "(2)(b)#2", "(2)(a)#4", "(2)(b)#3", "(2)(b)(i)", "(2)(b)(iii)", "(2)(a)#5", "(2)(b)#4", "(2)(a)#6", "(2)(b)#5", "(2)(a)#7", "(2)(a)#8", "(2)(b)#6"])]


/-- Central Laws Extension to Jammu and Kashmir Act, 1968: every section's subdivision paths. Source: India Code the-central-laws-extension-to-jammu-and-kashmir-act-1968. -/
def index : ActIndex := {
  id := "central-laws-extension-to-jammu-and-kashmir-act-1968", title := "Central Laws Extension to Jammu and Kashmir Act, 1968",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralLawsExtensionToJammuAndKashmirAct1968
