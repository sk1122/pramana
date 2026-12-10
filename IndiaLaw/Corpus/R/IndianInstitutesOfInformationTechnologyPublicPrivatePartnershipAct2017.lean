import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianInstitutesOfInformationTechnologyPublicPrivatePartnershipAct2017
import IndiaLaw.Corpus.A.RightToInformationAct2005

namespace IndiaLaw.Corpus.R.IndianInstitutesOfInformationTechnologyPublicPrivatePartnershipAct2017
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianInstitutesOfInformationTechnologyPublicPrivatePartnershipAct2017.index, IndiaLaw.Corpus.A.RightToInformationAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "14", "(4)"⟩, ⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "14", "(2)(c)"⟩, "clauses (c), (d), (f) and (h)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "14", "(4)"⟩, ⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "14", "(2)(d)"⟩, "clauses (c), (d), (f) and (h)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "14", "(4)"⟩, ⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "14", "(2)(f)"⟩, "clauses (c), (d), (f) and (h)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "14", "(4)"⟩, ⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "14", "(2)(h)"⟩, "clauses (c), (d), (f) and (h)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "18", "(2)"⟩, ⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "18", "(1)(e)"⟩, "clauses (e) and (f)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "18", "(2)"⟩, ⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "18", "(1)(f)"⟩, "clauses (e) and (f)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "15", "(4)"⟩, ⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "14", "(2)(i)"⟩, "clauses (e), (g) and (i) of sub-section (2) of section 14"⟩,
  ⟨⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "39", "(1)"⟩, ⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "38", "(2)(viii)"⟩, "clause (viii) of sub-section (2) of section 38"⟩,
  ⟨⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "46", "(2)"⟩, ⟨"indian-institutes-of-information-technology-public-private-partnership-act-2017", "46", "(1)"⟩, "sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndianInstitutesOfInformationTechnologyPublicPrivatePartnershipAct2017
