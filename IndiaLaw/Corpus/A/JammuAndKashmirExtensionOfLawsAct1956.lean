import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.JammuAndKashmirExtensionOfLawsAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["", "(a)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(a)#2", "(2)(a)#3", "(2)(a)(i)", "(2)(a)#4", "(2)(a)#5", "(2)(b)", "(2)(b)(i)", "(2)(b)(i)#2"])]


/-- Jammu and Kashmir Extension of Laws Act, 1956: every section's subdivision paths. Source: India Code the-jammu-and-kashmir-extension-of-laws-act-1956. -/
def index : ActIndex := {
  id := "jammu-and-kashmir-extension-of-laws-act-1956", title := "Jammu and Kashmir Extension of Laws Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.JammuAndKashmirExtensionOfLawsAct1956
