import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946

namespace IndiaLaw.Corpus.R.DelhiSpecialPoliceEstablishmentAct1946
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"delhi-special-police-establishment-act-1946", "6A", "(2)"⟩, ⟨"delhi-special-police-establishment-act-1946", "7", "/expl1"⟩, "clause (c) of the Explanation to section 7"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.DelhiSpecialPoliceEstablishmentAct1946
