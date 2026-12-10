import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalCommissionForHomoeopathyAct2020
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.NationalCommissionForHomoeopathyAct2020
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalCommissionForHomoeopathyAct2020.index, IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"national-commission-for-homoeopathy-act-2020", "51", "(3)(a)"⟩, ⟨"national-commission-for-homoeopathy-act-2020", "51", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-commission-for-homoeopathy-act-2020", "5", "(1)(c)"⟩, ⟨"national-commission-for-homoeopathy-act-2020", "4", "(4)(c)"⟩, "clause (c) of sub-section (4) of section 4"⟩,
  ⟨⟨"national-commission-for-homoeopathy-act-2020", "6", "(1)"⟩, ⟨"national-commission-for-homoeopathy-act-2020", "4", "(4)(c)"⟩, "clauses (b) and (c) of sub-section (4) of section 4"⟩,
  ⟨⟨"national-commission-for-homoeopathy-act-2020", "7", "(2)"⟩, ⟨"national-commission-for-homoeopathy-act-2020", "7", "(1)(e)"⟩, "clauses (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-homoeopathy-act-2020", "7", "(2)"⟩, ⟨"national-commission-for-homoeopathy-act-2020", "7", "(1)(f)"⟩, "clauses (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-homoeopathy-act-2020", "31", "(3)(a)"⟩, ⟨"national-commission-for-homoeopathy-act-2020", "31", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-commission-for-homoeopathy-act-2020", "31", "(3)(b)"⟩, ⟨"national-commission-for-homoeopathy-act-2020", "31", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-commission-for-homoeopathy-act-2020", "54", "(2)(b)"⟩, ⟨"national-commission-for-homoeopathy-act-2020", "4", "(4)(c)"⟩, "clause (c) of sub-section (4) of section 4"⟩,
  ⟨⟨"national-commission-for-homoeopathy-act-2020", "54", "(2)(h)"⟩, ⟨"national-commission-for-homoeopathy-act-2020", "10", "(1)(j)"⟩, "clause (j) of sub-section (1) of section 10"⟩,
  ⟨⟨"national-commission-for-homoeopathy-act-2020", "55", "(2)(zd)"⟩, ⟨"national-commission-for-homoeopathy-act-2020", "31", "(2)"⟩, "sub-section (2) of section 31"⟩,
  ⟨⟨"national-commission-for-homoeopathy-act-2020", "55", "(2)(ze)"⟩, ⟨"national-commission-for-homoeopathy-act-2020", "31", "/expl1"⟩, "clause (b) of the Explanation to section 31"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalCommissionForHomoeopathyAct2020
