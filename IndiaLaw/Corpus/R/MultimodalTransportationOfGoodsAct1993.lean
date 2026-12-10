import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.MultimodalTransportationOfGoodsAct1993

namespace IndiaLaw.Corpus.R.MultimodalTransportationOfGoodsAct1993
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.MultimodalTransportationOfGoodsAct1993.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"multimodal-transportation-of-goods-act-1993", "16", ""⟩, ⟨"multimodal-transportation-of-goods-act-1993", "13", "(1)/expl1"⟩, "the Explanation to sub-section (1) of section 13"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MultimodalTransportationOfGoodsAct1993
