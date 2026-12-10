import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DrugsAndCosmeticsAct1940
import IndiaLaw.Corpus.A.EssentialCommoditiesAct1955
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.EssentialCommoditiesAct1955
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DrugsAndCosmeticsAct1940.index, IndiaLaw.Corpus.A.EssentialCommoditiesAct1955.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"essential-commodities-act-1955", "10A", "(3)(ii)"⟩, ⟨"drugs-and-cosmetics-act-1940", "4", ""⟩, "Section 4 thereof"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"essential-commodities-act-1955", "10A", "(3)"⟩, ⟨"essential-commodities-act-1955", "10A", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(3)"⟩, ⟨"essential-commodities-act-1955", "10", ""⟩, "section 10"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(1)"⟩, ⟨"essential-commodities-act-1955", "3", ""⟩, "section 3"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(2)(a)"⟩, ⟨"essential-commodities-act-1955", "3", ""⟩, "section 3"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(4)"⟩, ⟨"essential-commodities-act-1955", "3", ""⟩, "section 3"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(2)"⟩, ⟨"essential-commodities-act-1955", "3", ""⟩, "section 3"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(3)"⟩, ⟨"essential-commodities-act-1955", "2A", ""⟩, "section 2A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 6 := by decide +kernel

end IndiaLaw.Corpus.R.EssentialCommoditiesAct1955
