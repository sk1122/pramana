import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DockWorkersRegulationOfEmploymentInapplicabilityToMajorPortsAct1997
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", [""]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)"])]


/-- Dock Workers Regulation of Employment Inapplicability to Major Ports Act, 1997: every section's subdivision paths. Source: India Code the-dock-workers-regulation-of-employment-inapplicability-to-major-ports-act-1997. -/
def index : ActIndex := {
  id := "dock-workers-regulation-of-employment-inapplicability-to-major-ports-act-1997", title := "Dock Workers Regulation of Employment Inapplicability to Major Ports Act, 1997",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DockWorkersRegulationOfEmploymentInapplicabilityToMajorPortsAct1997
