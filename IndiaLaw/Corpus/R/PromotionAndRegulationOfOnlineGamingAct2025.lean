import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.PromotionAndRegulationOfOnlineGamingAct2025

namespace IndiaLaw.Corpus.R.PromotionAndRegulationOfOnlineGamingAct2025
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.PromotionAndRegulationOfOnlineGamingAct2025.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "19", "(2)(a)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "3", "(2)(e)"⟩, "clause (e) of sub-section (2) of section 3"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "19", "(2)(b)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "4", "(2)(f)"⟩, "clause (f) of sub-section (2) of section 4"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "19", "(2)(d)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "8", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 8"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PromotionAndRegulationOfOnlineGamingAct2025
