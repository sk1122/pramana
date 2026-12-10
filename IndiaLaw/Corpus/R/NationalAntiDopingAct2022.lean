import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalAntiDopingAct2022

namespace IndiaLaw.Corpus.R.NationalAntiDopingAct2022
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalAntiDopingAct2022.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-anti-doping-act-2022", "7", "(8)(a)(i)"⟩, ⟨"national-anti-doping-act-2022", "7", "(b)(iv)"⟩, "sub-clause (iv) or sub-clause (v) of clause (b)"⟩,
  ⟨⟨"national-anti-doping-act-2022", "7", "(8)(a)(i)"⟩, ⟨"national-anti-doping-act-2022", "7", "(b)(v)"⟩, "sub-clause (iv) or sub-clause (v) of clause (b)"⟩,
  ⟨⟨"national-anti-doping-act-2022", "24", ""⟩, ⟨"national-anti-doping-act-2022", "24", "(1)"⟩, "sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalAntiDopingAct2022
