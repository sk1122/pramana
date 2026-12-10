import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalMedicalCommissionAct2019
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.NationalMedicalCommissionAct2019
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalMedicalCommissionAct2019.index, IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"national-medical-commission-act-2019", "55", "(3)(a)"⟩, ⟨"national-medical-commission-act-2019", "55", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-medical-commission-act-2019", "7", "(2)"⟩, ⟨"national-medical-commission-act-2019", "7", "(1)(e)"⟩, "clauses (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"national-medical-commission-act-2019", "7", "(2)"⟩, ⟨"national-medical-commission-act-2019", "7", "(1)(f)"⟩, "clauses (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"national-medical-commission-act-2019", "19", "(3)"⟩, ⟨"national-medical-commission-act-2019", "6", "(8)"⟩, "sub-sections (3), (5), (6), (7) and (8) of section 6"⟩,
  ⟨⟨"national-medical-commission-act-2019", "57", "(2)(zi)"⟩, ⟨"national-medical-commission-act-2019", "30", "/expl1"⟩, "clause (b) of the Explanation to section 30"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalMedicalCommissionAct2019
