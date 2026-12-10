import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalCommissionForAlliedAndHealthcareProfessionsAct2021
import IndiaLaw.Corpus.A.NationalMedicalCommissionAct2019
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.NationalCommissionForAlliedAndHealthcareProfessionsAct2021
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalCommissionForAlliedAndHealthcareProfessionsAct2021.index, IndiaLaw.Corpus.A.NationalMedicalCommissionAct2019.index, IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "6", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)(c)(iii)"⟩, "clauses (i) to (ix) of sub-section (3) of section 3"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "6", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)(c)(iv)"⟩, "clauses (i) to (ix) of sub-section (3) of section 3"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "6", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)(c)(v)"⟩, "clauses (i) to (ix) of sub-section (3) of section 3"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "6", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)(c)(vi)"⟩, "clauses (i) to (ix) of sub-section (3) of section 3"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "6", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)(c)(vii)"⟩, "clauses (i) to (ix) of sub-section (3) of section 3"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "6", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)(c)(viii)"⟩, "clauses (i) to (ix) of sub-section (3) of section 3"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "6", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)(b)(ix)"⟩, "clauses (i) to (ix) of sub-section (3) of section 3"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "2", "(n)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "2", "(d)(i)"⟩, "sub-clauses (i) and (ii) of clause (d)"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "2", "(n)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "2", "(d)(ii)"⟩, "sub-clauses (i) and (ii) of clause (d)"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "2", "(n)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(d)(iii)"⟩, "sub-clause (iii) of clause (d) of section 3"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)(d)(iii)"⟩, "sub-clauses (i), (ii) and (iii) of clause (d) of sub-section (3) of section 3"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)(d)(iii)"⟩, "sub-clauses (i), (ii) and (iii) of clause (d) of sub-section (3) of section 3"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "5", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "4", ""⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "5", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)(d)(iii)"⟩, "sub-clauses (i), (ii) and (iii) of clause (d) of sub-section (3) of section 3"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "5", "(2)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "5", "(1)(d)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "5", "(2)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "5", "(1)(e)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "6", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)(ii)"⟩, "clauses (i) to (ix) of sub-section (3) of section 3"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "23", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "22", "(3)(f)"⟩, "clauses (e) and (f) of sub-section (3) of section 22"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "23", "(2)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "22", "(3)(f)"⟩, "clauses (e) and (f) of sub-section (3) of section 22"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "24", "(1)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "22", "(3)(f)"⟩, "clauses (e) and (f) of sub-section (3) of section 22"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "24", "(2)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "24", "(1)(d)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "24", "(2)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "24", "(1)(e)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "40", "(1)(a)(i)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "40", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "40", "(3)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "40", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "40", "(4)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "40", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "65", "(2)(c)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "3", "(3)(d)(iii)"⟩, "sub-clause (iii) of clause (d) of sub-section (3) of section 3"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "65", "(2)(d)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "4", ""⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "65", "(2)(e)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "4", ""⟩, "sub-section (3) of section 4"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "65", "(2)(o)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "40", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 40"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "65", "(2)(p)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "46", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 46"⟩,
  ⟨⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "66", "(2)(s)"⟩, ⟨"national-commission-for-allied-and-healthcare-professions-act-2021", "40", "(5)(g)"⟩, "clause (g) of sub-section (5) of section 40"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.NationalCommissionForAlliedAndHealthcareProfessionsAct2021
