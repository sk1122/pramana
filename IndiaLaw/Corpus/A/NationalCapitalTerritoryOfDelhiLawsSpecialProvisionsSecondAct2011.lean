import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalCapitalTerritoryOfDelhiLawsSpecialProvisionsSecondAct2011
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(i)", "(ii)", "(i)#2", "(j)", "(2)"]),
    ("7", ["(1)", "(1)(a)", "(1)(c)", "(1)(c)(i)", "(1)(c)(ii)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(3)", "(3)(a)", "(3)(b)", "(4)"]),
    ("8", ["", "(b)"]),
    ("9", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)"]),
    ("11", ["(a)"])]


/-- National Capital Territory of Delhi Laws Special Provisions Second Act, 2011: every section's subdivision paths. Source: India Code the-national-capital-territory-of-delhi-laws-special-provisions-second-act-2011. -/
def index : ActIndex := {
  id := "national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", title := "National Capital Territory of Delhi Laws Special Provisions Second Act, 2011",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["6"] := by decide +kernel

end IndiaLaw.Corpus.A.NationalCapitalTerritoryOfDelhiLawsSpecialProvisionsSecondAct2011
