import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.FoodCorporationsAct1964
import IndiaLaw.Corpus.A.WarehousingCorporationsAct1962

namespace IndiaLaw.Corpus.R.FoodCorporationsAct1964
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.FoodCorporationsAct1964.index, IndiaLaw.Corpus.A.WarehousingCorporationsAct1962.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"food-corporations-act-1964", "12A", "(4B)(a)(i)"⟩, ⟨"food-corporations-act-1964", "12A", "(5)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"food-corporations-act-1964", "8", "(1)(c)"⟩, ⟨"warehousing-corporations-act-1962", "3", ""⟩, "section 3 of the Warehousing Corporations Act, 1962"⟩,
  ⟨⟨"food-corporations-act-1964", "12A", "(4C)"⟩, ⟨"food-corporations-act-1964", "4B", ""⟩, "section (4B)"⟩,
  ⟨⟨"food-corporations-act-1964", "16", "(4)"⟩, ⟨"food-corporations-act-1964", "16", "(3)(c)"⟩, "clauses (a) and (c) of sub-section (3)"⟩,
  ⟨⟨"food-corporations-act-1964", "16", "(6)"⟩, ⟨"food-corporations-act-1964", "20", "(e)"⟩, "clause (e) of section 20"⟩,
  ⟨⟨"food-corporations-act-1964", "16", "(10)(i)"⟩, ⟨"food-corporations-act-1964", "16", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"food-corporations-act-1964", "16", "(11)"⟩, ⟨"food-corporations-act-1964", "16", "(10)(b)"⟩, "clause (b) of sub-section (10)"⟩,
  ⟨⟨"food-corporations-act-1964", "27", "(1)(a)(i)"⟩, ⟨"food-corporations-act-1964", "27", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.FoodCorporationsAct1964
