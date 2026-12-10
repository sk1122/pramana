import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.UnitedNationsPrivilegesAndImmunitiesAct1947
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["(1)", "(2)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(b)#2", "(2)(a)#2", "(2)(b)#3", "(2)(c)#2", "(2)(a)#3", "(2)(b)#4", "(2)(c)#3", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(a)#4", "(2)(b)#5", "(2)(c)#4", "(2)(d)#2", "(2)(e)#2", "(2)(f)#2", "(2)(g)", "(2)(a)#5", "(2)(b)#6", "(2)(c)#5", "(2)(d)#3", "(2)(e)#3", "(2)(f)#3", "(2)(a)#6", "(2)(b)#7"])]


/-- United Nations Privileges and Immunities Act, 1947: every section's subdivision paths. Source: India Code the-united-nations-privileges-and-immunities-act-1947. -/
def index : ActIndex := {
  id := "united-nations-privileges-and-immunities-act-1947", title := "United Nations Privileges and Immunities Act, 1947",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.UnitedNationsPrivilegesAndImmunitiesAct1947
