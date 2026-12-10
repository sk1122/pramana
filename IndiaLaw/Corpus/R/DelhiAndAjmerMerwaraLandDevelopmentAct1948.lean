import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelhiAndAjmerMerwaraLandDevelopmentAct1948
import IndiaLaw.Corpus.A.IndianForestAct1927

namespace IndiaLaw.Corpus.R.DelhiAndAjmerMerwaraLandDevelopmentAct1948
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelhiAndAjmerMerwaraLandDevelopmentAct1948.index, IndiaLaw.Corpus.A.IndianForestAct1927.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"delhi-and-ajmer-merwara-land-development-act-1948", "25", "(2)(a)"⟩, ⟨"delhi-and-ajmer-merwara-land-development-act-1948", "24", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"delhi-and-ajmer-merwara-land-development-act-1948", "25", "(2)(a)"⟩, ⟨"delhi-and-ajmer-merwara-land-development-act-1948", "25", "(i)"⟩, "sub-clause (i) thereof"⟩,
  ⟨⟨"delhi-and-ajmer-merwara-land-development-act-1948", "25", "(2)(a)"⟩, ⟨"delhi-and-ajmer-merwara-land-development-act-1948", "25", "(ii)"⟩, "sub-clause (ii) thereof"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.DelhiAndAjmerMerwaraLandDevelopmentAct1948
