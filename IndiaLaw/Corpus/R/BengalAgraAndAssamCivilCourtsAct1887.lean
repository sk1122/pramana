import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BengalAgraAndAssamCivilCourtsAct1887
import IndiaLaw.Corpus.A.ProvincialSmallCauseCourtsAct1887

namespace IndiaLaw.Corpus.R.BengalAgraAndAssamCivilCourtsAct1887
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BengalAgraAndAssamCivilCourtsAct1887.index, IndiaLaw.Corpus.A.ProvincialSmallCauseCourtsAct1887.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "23", "(3)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "23", "(2)(d)"⟩, "clause (d)"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "23", "(3)(i)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "23", "(2)(d)"⟩, "clause (d)"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "25", "(3)"⟩, ⟨"provincial-small-cause-courts-act-1887", "15", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "40", "(1)"⟩, ⟨"provincial-small-cause-courts-act-1887", "32", ""⟩, "sections 15, 32, 37, 38 and 39"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "8", "(1)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "4", ""⟩, "section 4"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "12", "(a)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "3", ""⟩, "Section 3, 4, 6, 10, 11, 13, 18, 21, 22, 23, 24 and 25"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "12", "(a)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "4", ""⟩, "Section 3, 4, 6, 10, 11, 13, 18, 21, 22, 23, 24 and 25"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "12", "(b)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "3", ""⟩, "Sections 3, 4, 13, 19, 21, 22, 23, 24 and 25"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "12", "(b)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "4", ""⟩, "Sections 3, 4, 13, 19, 21, 22, 23, 24 and 25"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "12", "(b)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "19", ""⟩, "Sections 3, 4, 13, 19, 21, 22, 23, 24 and 25"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "17", "(1)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "17", "(2)"⟩, "sub-section (2) of Section 17 of the Bengal, Agra and Assam Civil Courts Act, 1887"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "18", "(2)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "19", ""⟩, "section 19 of the Bengal, Agra and Assam Civil Courts Act, 1887"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "18", "(2)(b)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "19", ""⟩, "Section 19 of the Bengal, Agra and Assam Civil Courts Act, 1887"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "36", "(2)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "4", ""⟩, "sections 4, 5, 6, 8, 10 or 11"⟩,
  ⟨⟨"bengal-agra-and-assam-civil-courts-act-1887", "36", "(2)"⟩, ⟨"bengal-agra-and-assam-civil-courts-act-1887", "5", ""⟩, "sections 4, 5, 6, 8, 10 or 11"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 10 := by decide +kernel

end IndiaLaw.Corpus.R.BengalAgraAndAssamCivilCourtsAct1887
