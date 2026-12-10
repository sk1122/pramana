import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalDentalCommissionAct2023
import IndiaLaw.Corpus.A.NationalMedicalCommissionAct2019

namespace IndiaLaw.Corpus.R.NationalDentalCommissionAct2023
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalDentalCommissionAct2023.index, IndiaLaw.Corpus.A.NationalMedicalCommissionAct2019.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"national-dental-commission-act-2023", "52", "(3)(a)"⟩, ⟨"national-dental-commission-act-2023", "52", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-dental-commission-act-2023", "7", "(2)"⟩, ⟨"national-dental-commission-act-2023", "7", "(1)(e)"⟩, "clauses (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"national-dental-commission-act-2023", "7", "(2)"⟩, ⟨"national-dental-commission-act-2023", "7", "(1)(f)"⟩, "clauses (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"national-dental-commission-act-2023", "54", "(2)(zc)"⟩, ⟨"national-dental-commission-act-2023", "29", "/expl1"⟩, "clause (b) of the Explanation to section 29"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalDentalCommissionAct2023
