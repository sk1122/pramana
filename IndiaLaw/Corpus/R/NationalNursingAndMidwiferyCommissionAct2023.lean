import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianNursingCouncilAct1947
import IndiaLaw.Corpus.A.NationalNursingAndMidwiferyCommissionAct2023
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.NationalNursingAndMidwiferyCommissionAct2023
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianNursingCouncilAct1947.index, IndiaLaw.Corpus.A.NationalNursingAndMidwiferyCommissionAct2023.index, IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "2", "(d)(v)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "5", "(5)"⟩, "sub-sections (5)"⟩,
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "50", "(3)(a)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "50", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "2", "(d)(v)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "4", "(l)"⟩, "sub-sections (g), (h), (i), (j), (k) and (l) of section 4"⟩,
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "2", "(o)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "11", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 11"⟩,
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "5", "(1)(i)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "4", "(l)"⟩, "clauses (a), (j), (k) and (l) of section 4"⟩,
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "6", "(1)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "4", "(l)"⟩, "clauses (i), (j), (k) and (l) of section 4"⟩,
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "6", "(4)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "4", "(l)"⟩, "clause (i) or clause (j) or clause (k) or clause (l) of section 4"⟩,
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "6", "(5)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "4", "(l)"⟩, "clauses (i), (j), (k) and (l) of section 4"⟩,
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "6", "(6)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "4", "(l)"⟩, "clauses (i), (j), (k) and (l) of section 4"⟩,
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "6", "(8)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "4", "(l)"⟩, "clauses (i), (j), (k) and (l) of section 4"⟩,
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "7", "(2)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "7", "(1)(e)"⟩, "clauses (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "7", "(2)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "7", "(1)(f)"⟩, "clauses (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "51", "(2)(b)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "4", "(l)"⟩, "clauses (g), (h), (i), (j), (k) and (l), of section 4"⟩,
  ⟨⟨"national-nursing-and-midwifery-commission-act-2023", "52", "(2)(y)"⟩, ⟨"national-nursing-and-midwifery-commission-act-2023", "24", "/expl1"⟩, "the Explanation to section 24"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalNursingAndMidwiferyCommissionAct2023
