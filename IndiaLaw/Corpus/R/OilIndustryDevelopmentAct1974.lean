import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.OilIndustryDevelopmentAct1974
import IndiaLaw.Corpus.A.PetroleumAndNaturalGasRegulatoryBoardAct2006
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.OilIndustryDevelopmentAct1974
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.OilIndustryDevelopmentAct1974.index, IndiaLaw.Corpus.A.PetroleumAndNaturalGasRegulatoryBoardAct2006.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"oil-industry-development-act-1974", "9", "(3)"⟩, ⟨"transfer-of-property-act-1882", "69", "(1)(b)"⟩, "clause (a) or clause (b) of sub-section (1)"⟩,
  ⟨⟨"oil-industry-development-act-1974", "9", "(4)"⟩, ⟨"transfer-of-property-act-1882", "69", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"oil-industry-development-act-1974", "9", "(9)(a)"⟩, ⟨"transfer-of-property-act-1882", "69", "(1)(c)"⟩, "clause (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"oil-industry-development-act-1974", "25", "(2)"⟩, ⟨"oil-industry-development-act-1974", "25", "(1)"⟩, "sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.OilIndustryDevelopmentAct1974
