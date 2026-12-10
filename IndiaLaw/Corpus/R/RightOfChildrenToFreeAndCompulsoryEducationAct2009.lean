import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CommissionsForProtectionOfChildRightsAct2005
import IndiaLaw.Corpus.A.NationalTrustForWelfareOfPersonsWithAutismCerebralPalsyMentalRetardationAndMultipleDisabilitiesAct1999
import IndiaLaw.Corpus.A.RightOfChildrenToFreeAndCompulsoryEducationAct2009

namespace IndiaLaw.Corpus.R.RightOfChildrenToFreeAndCompulsoryEducationAct2009
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CommissionsForProtectionOfChildRightsAct2005.index, IndiaLaw.Corpus.A.NationalTrustForWelfareOfPersonsWithAutismCerebralPalsyMentalRetardationAndMultipleDisabilitiesAct1999.index, IndiaLaw.Corpus.A.RightOfChildrenToFreeAndCompulsoryEducationAct2009.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "31", "(3)"⟩, ⟨"right-of-children-to-free-and-compulsory-education-act-2009", "24", "(1)(c)"⟩, "clauses (a) to (c) of sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "3", "(3)"⟩, ⟨"national-trust-for-welfare-of-persons-with-autism-cerebral-palsy-mental-retardation-and-multiple-disabilities-act-1999", "3", "(h)"⟩, "clause (h)"⟩,
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "5", "(1)"⟩, ⟨"right-of-children-to-free-and-compulsory-education-act-2009", "2", "(n)(iv)"⟩, "sub-clauses (iii) and (iv) of clause (n) of section 2"⟩,
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "5", "(2)"⟩, ⟨"right-of-children-to-free-and-compulsory-education-act-2009", "2", "(n)(iv)"⟩, "sub-clauses (iii) and (iv) of clause (n) of section 2"⟩,
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "12", "(1)(c)"⟩, ⟨"right-of-children-to-free-and-compulsory-education-act-2009", "2", "(n)(iv)"⟩, "sub-clauses (iii) and (iv) of clause (n) of section 2"⟩,
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "12", "(2)"⟩, ⟨"right-of-children-to-free-and-compulsory-education-act-2009", "2", "(n)(iv)"⟩, "sub-clause (iv) of clause (n) of section 2"⟩,
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "21", "(1)"⟩, ⟨"right-of-children-to-free-and-compulsory-education-act-2009", "2", "(n)(iv)"⟩, "sub-clause (iv) of clause (n) of section 2"⟩,
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "21", "(2)(a)"⟩, ⟨"right-of-children-to-free-and-compulsory-education-act-2009", "2", "(ii)"⟩, "sub-section (ii) of clause (n) of section 2"⟩,
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "32", "(4)"⟩, ⟨"right-of-children-to-free-and-compulsory-education-act-2009", "31", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 31"⟩,
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "38", "(2)(j)"⟩, ⟨"right-of-children-to-free-and-compulsory-education-act-2009", "21", "(2)(d)"⟩, "clause (d) of sub-section (2) of section 21"⟩,
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "38", "(2)(m)"⟩, ⟨"right-of-children-to-free-and-compulsory-education-act-2009", "24", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 24"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.RightOfChildrenToFreeAndCompulsoryEducationAct2009
