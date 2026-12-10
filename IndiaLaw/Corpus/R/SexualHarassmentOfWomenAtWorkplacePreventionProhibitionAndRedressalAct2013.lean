import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.SexualHarassmentOfWomenAtWorkplacePreventionProhibitionAndRedressalAct2013

namespace IndiaLaw.Corpus.R.SexualHarassmentOfWomenAtWorkplacePreventionProhibitionAndRedressalAct2013
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.SexualHarassmentOfWomenAtWorkplacePreventionProhibitionAndRedressalAct2013.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"sexual-harassment-of-women-at-workplace-prevention-prohibition-and-redressal-act-2013", "29", "(2)(f)"⟩, ⟨"sexual-harassment-of-women-at-workplace-prevention-prohibition-and-redressal-act-2013", "11", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 11"⟩,
  ⟨⟨"sexual-harassment-of-women-at-workplace-prevention-prohibition-and-redressal-act-2013", "29", "(2)(g)"⟩, ⟨"sexual-harassment-of-women-at-workplace-prevention-prohibition-and-redressal-act-2013", "12", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 12"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.SexualHarassmentOfWomenAtWorkplacePreventionProhibitionAndRedressalAct2013
