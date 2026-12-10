import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalGreenTribunalAct2010
import IndiaLaw.Corpus.A.VanSanrakshanEvamSamvardhanAdhiniyam1980

namespace IndiaLaw.Corpus.R.VanSanrakshanEvamSamvardhanAdhiniyam1980
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalGreenTribunalAct2010.index, IndiaLaw.Corpus.A.VanSanrakshanEvamSamvardhanAdhiniyam1980.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "3B", "(1)(a)"⟩, ⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "3B", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "3B", "(2)"⟩, ⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "3B", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.VanSanrakshanEvamSamvardhanAdhiniyam1980
