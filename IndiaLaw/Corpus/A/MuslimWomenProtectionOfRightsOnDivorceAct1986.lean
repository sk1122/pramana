import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MuslimWomenProtectionOfRightsOnDivorceAct1986
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(a)", "(b)", "(b)(ii)", "(c)", "(d)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)", "(3)(a)", "(4)"]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("7", [""]),
    ("8", ["(a)", "(b)"])]


/-- Muslim Women Protection of Rights on Divorce Act, 1986: every section's subdivision paths. Source: India Code the-muslim-women-protection-of-rights-on-divorce-act-1986. -/
def index : ActIndex := {
  id := "muslim-women-protection-of-rights-on-divorce-act-1986", title := "Muslim Women Protection of Rights on Divorce Act, 1986",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MuslimWomenProtectionOfRightsOnDivorceAct1986
