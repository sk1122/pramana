import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AdvocatesAct1961
import IndiaLaw.Corpus.A.LegalPractitionersAct1879
import IndiaLaw.Corpus.A.LimitationAct1963

namespace IndiaLaw.Corpus.R.AdvocatesAct1961
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AdvocatesAct1961.index, IndiaLaw.Corpus.A.LegalPractitionersAct1879.index, IndiaLaw.Corpus.A.LimitationAct1963.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"advocates-act-1961", "3", "(1)(c)(i)"⟩, ⟨"advocates-act-1961", "3", "(iiia)"⟩, "sub-clause (iiia)"⟩,
  ⟨⟨"advocates-act-1961", "3", "(2)(a)"⟩, ⟨"legal-practitioners-act-1879", "6", ""⟩, "sections 6, 7, 18 and 37 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(2)(a)"⟩, ⟨"legal-practitioners-act-1879", "7", ""⟩, "sections 6, 7, 18 and 37 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(2)(a)"⟩, ⟨"legal-practitioners-act-1879", "18", ""⟩, "sections 6, 7, 18 and 37 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(2)(a)"⟩, ⟨"legal-practitioners-act-1879", "37", ""⟩, "sections 6, 7, 18 and 37 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(2)(a)"⟩, ⟨"legal-practitioners-act-1879", "8", ""⟩, "sections 8, 9, 16, 17, 19 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(2)(a)"⟩, ⟨"legal-practitioners-act-1879", "9", ""⟩, "sections 8, 9, 16, 17, 19 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(2)(a)"⟩, ⟨"legal-practitioners-act-1879", "16", ""⟩, "sections 8, 9, 16, 17, 19 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(2)(a)"⟩, ⟨"legal-practitioners-act-1879", "17", ""⟩, "sections 8, 9, 16, 17, 19 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(2)(a)"⟩, ⟨"legal-practitioners-act-1879", "19", ""⟩, "sections 8, 9, 16, 17, 19 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(2)(a)"⟩, ⟨"legal-practitioners-act-1879", "41", ""⟩, "sections 8, 9, 16, 17, 19 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(3)(a)"⟩, ⟨"legal-practitioners-act-1879", "4", ""⟩, "sections 4, 5, 10 and 20 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(3)(a)"⟩, ⟨"legal-practitioners-act-1879", "5", ""⟩, "sections 4, 5, 10 and 20 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(3)(a)"⟩, ⟨"legal-practitioners-act-1879", "10", ""⟩, "sections 4, 5, 10 and 20 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(3)(a)"⟩, ⟨"legal-practitioners-act-1879", "20", ""⟩, "sections 4, 5, 10 and 20 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(3)(a)"⟩, ⟨"legal-practitioners-act-1879", "8", ""⟩, "sections 8, 9, 19 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(3)(a)"⟩, ⟨"legal-practitioners-act-1879", "9", ""⟩, "sections 8, 9, 19 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(3)(a)"⟩, ⟨"legal-practitioners-act-1879", "19", ""⟩, "sections 8, 9, 19 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(3)(a)"⟩, ⟨"legal-practitioners-act-1879", "41", ""⟩, "sections 8, 9, 19 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "12", ""⟩, "sections 12 to 15"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "13", ""⟩, "sections 12 to 15"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "14", ""⟩, "sections 12 to 15"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "15", ""⟩, "sections 12 to 15"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "21", ""⟩, "sections 21 to 24"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "22", ""⟩, "sections 21 to 24"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "23", ""⟩, "sections 21 to 24"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "24", ""⟩, "sections 21 to 24"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "39", ""⟩, "sections 39 and 40 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "40", ""⟩, "sections 39 and 40 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "16", ""⟩, "sections 16, 17 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "17", ""⟩, "sections 16, 17 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)(a)"⟩, ⟨"legal-practitioners-act-1879", "41", ""⟩, "sections 16, 17 and 41 of that Act"⟩,
  ⟨⟨"advocates-act-1961", "3", "(5)(a)"⟩, ⟨"legal-practitioners-act-1879", "1", ""⟩, "sections 1, 3 and 36 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(5)(a)"⟩, ⟨"legal-practitioners-act-1879", "3", ""⟩, "sections 1, 3 and 36 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(5)(a)"⟩, ⟨"legal-practitioners-act-1879", "36", ""⟩, "sections 1, 3 and 36 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(6)"⟩, ⟨"advocates-act-1961", "45A", ""⟩, "section 45A of the Advocates Act, 1961"⟩,
  ⟨⟨"advocates-act-1961", "3", "(6)"⟩, ⟨"legal-practitioners-act-1879", "1", ""⟩, "sections 1, 3 and 36 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(6)"⟩, ⟨"legal-practitioners-act-1879", "3", ""⟩, "sections 1, 3 and 36 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(6)"⟩, ⟨"legal-practitioners-act-1879", "36", ""⟩, "sections 1, 3 and 36 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"advocates-act-1961", "3", "(4)"⟩, ⟨"legal-practitioners-act-1879", "50", ""⟩, "sub-section (2) of section 50"⟩,
  ⟨⟨"advocates-act-1961", "3", "(2)"⟩, ⟨"advocates-act-1961", "1", ""⟩, "section (1) of section 56"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 40 := by decide +kernel

end IndiaLaw.Corpus.R.AdvocatesAct1961
