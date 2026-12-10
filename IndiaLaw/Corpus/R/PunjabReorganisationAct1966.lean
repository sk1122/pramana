import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.PublicDebtAct1944
import IndiaLaw.Corpus.A.PunjabReorganisationAct1966
import IndiaLaw.Corpus.A.StatesReorganisationAct1956

namespace IndiaLaw.Corpus.R.PunjabReorganisationAct1966
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.PublicDebtAct1944.index, IndiaLaw.Corpus.A.PunjabReorganisationAct1966.index, IndiaLaw.Corpus.A.StatesReorganisationAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"punjab-reorganisation-act-1966", "3", "(3)"⟩, ⟨"punjab-reorganisation-act-1966", "3", "(1)(e)"⟩, "clauses (c), (d) and (e) of sub-section (1)"⟩,
  ⟨⟨"punjab-reorganisation-act-1966", "3", "(3)(i)"⟩, ⟨"punjab-reorganisation-act-1966", "3", "(1)(e)"⟩, "clauses (d) and (e) of sub-section (1)"⟩,
  ⟨⟨"punjab-reorganisation-act-1966", "5", "(4)"⟩, ⟨"punjab-reorganisation-act-1966", "5", "(1)(f)"⟩, "clause (f) of sub-section (1)"⟩,
  ⟨⟨"punjab-reorganisation-act-1966", "59", "(1)(a)"⟩, ⟨"punjab-reorganisation-act-1966", "59", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"punjab-reorganisation-act-1966", "61", "(a)"⟩, ⟨"punjab-reorganisation-act-1966", "61", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"punjab-reorganisation-act-1966", "70", "(1)"⟩, ⟨"punjab-reorganisation-act-1966", "5A", ""⟩, "sub-section (1) of section 5A"⟩,
  ⟨⟨"punjab-reorganisation-act-1966", "70", "(1)(a)"⟩, ⟨"punjab-reorganisation-act-1966", "70", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"punjab-reorganisation-act-1966", "86", ""⟩, ⟨"states-reorganisation-act-1956", "15", ""⟩, "clause (a) of section 15 of the States Reorganisation Act, 1956"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.PunjabReorganisationAct1966
