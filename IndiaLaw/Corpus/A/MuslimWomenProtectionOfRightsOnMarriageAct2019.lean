import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MuslimWomenProtectionOfRightsOnMarriageAct2019
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["", "(a)", "(b)"]),
    ("8", ["(1)", "(2)"])]


/-- Muslim Women Protection of Rights on Marriage Act, 2019: every section's subdivision paths. Source: India Code the-muslim-women-protection-of-rights-on-marriage-act-2019. -/
def index : ActIndex := {
  id := "muslim-women-protection-of-rights-on-marriage-act-2019", title := "Muslim Women Protection of Rights on Marriage Act, 2019",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MuslimWomenProtectionOfRightsOnMarriageAct2019
