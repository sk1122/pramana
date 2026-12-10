import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.EssentialCommoditiesAct1955
import IndiaLaw.Corpus.A.NationalFoodSecurityAct2013

namespace IndiaLaw.Corpus.R.NationalFoodSecurityAct2013
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.EssentialCommoditiesAct1955.index, IndiaLaw.Corpus.A.NationalFoodSecurityAct2013.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-food-security-act-2013", "2", "(4)"⟩, ⟨"essential-commodities-act-1955", "3", ""⟩, "section 3 of the Essential Commodities Act,1955"⟩,
  ⟨⟨"national-food-security-act-2013", "2", "(7)"⟩, ⟨"national-food-security-act-2013", "8", ""⟩, "section 8"⟩,
  ⟨⟨"national-food-security-act-2013", "4", "(a)"⟩, ⟨"national-food-security-act-2013", "4", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"national-food-security-act-2013", "10", "(2)"⟩, ⟨"national-food-security-act-2013", "9", ""⟩, "section 9"⟩,
  ⟨⟨"national-food-security-act-2013", "16", "(10)"⟩, ⟨"national-food-security-act-2013", "16", "(9)(d)"⟩, "clause (d) or clause (e) of sub-section (9)"⟩,
  ⟨⟨"national-food-security-act-2013", "16", "(10)"⟩, ⟨"national-food-security-act-2013", "16", "(9)(e)"⟩, "clause (d) or clause (e) of sub-section (9)"⟩,
  ⟨⟨"national-food-security-act-2013", "24", "(4)"⟩, ⟨"national-food-security-act-2013", "8", ""⟩, "section 8"⟩,
  ⟨⟨"national-food-security-act-2013", "39", "(2)(a)"⟩, ⟨"national-food-security-act-2013", "4", "(b)"⟩, "clause (b) of section 4"⟩,
  ⟨⟨"national-food-security-act-2013", "39", "(2)(c)"⟩, ⟨"national-food-security-act-2013", "8", ""⟩, "section 8"⟩,
  ⟨⟨"national-food-security-act-2013", "45", "(2)(a)(i)"⟩, ⟨"national-food-security-act-2013", "31", ""⟩, "section 31"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 6 := by decide +kernel

end IndiaLaw.Corpus.R.NationalFoodSecurityAct2013
