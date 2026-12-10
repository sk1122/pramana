import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalCouncilForTeacherEducationAct1993
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.NationalCouncilForTeacherEducationAct1993
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalCouncilForTeacherEducationAct1993.index, IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"national-council-for-teacher-education-act-1993", "20", "(5)"⟩, ⟨"national-council-for-teacher-education-act-1993", "20", "(3)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"national-council-for-teacher-education-act-1993", "31", "(2)(c)"⟩, ⟨"national-council-for-teacher-education-act-1993", "3", "(3)"⟩, "sub-section (3)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-council-for-teacher-education-act-1993", "4", "(4)"⟩, ⟨"national-council-for-teacher-education-act-1993", "3", "(4)(n)"⟩, "clauses (a) to (l) and clauses (n) and (o) of sub-section (4) of section 3"⟩,
  ⟨⟨"national-council-for-teacher-education-act-1993", "6", "(a)"⟩, ⟨"national-council-for-teacher-education-act-1993", "5", "(e)"⟩, "clause (e) of that section"⟩,
  ⟨⟨"national-council-for-teacher-education-act-1993", "14", "(3)(a)"⟩, ⟨"national-council-for-teacher-education-act-1993", "14", "(b)"⟩, "sub-clause (b)"⟩,
  ⟨⟨"national-council-for-teacher-education-act-1993", "14", "(5)"⟩, ⟨"national-council-for-teacher-education-act-1993", "14", "(3)(b)"⟩, "clause (b) of sub-section (3)"⟩,
  ⟨⟨"national-council-for-teacher-education-act-1993", "31", "(2)(b)"⟩, ⟨"national-council-for-teacher-education-act-1993", "3", "(4)(n)"⟩, "clause (n) of sub-section (4) of section 3"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalCouncilForTeacherEducationAct1993
