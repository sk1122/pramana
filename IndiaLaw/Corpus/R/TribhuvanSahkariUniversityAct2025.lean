import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.RightToInformationAct2005
import IndiaLaw.Corpus.A.TribhuvanSahkariUniversityAct2025

namespace IndiaLaw.Corpus.R.TribhuvanSahkariUniversityAct2025
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.RightToInformationAct2005.index, IndiaLaw.Corpus.A.TribhuvanSahkariUniversityAct2025.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"tribhuvan-sahkari-university-act-2025", "53", "(b)"⟩, ⟨"tribhuvan-sahkari-university-act-2025", "7", "(1)(xix)(xxi)"⟩, "clauses (viii), (x), (xvii) and clause (xxi) of sub-section (1) of section 7"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"tribhuvan-sahkari-university-act-2025", "22", "(1)"⟩, ⟨"tribhuvan-sahkari-university-act-2025", "2", "(c)"⟩, "clauses (c) to (k) of section (2)"⟩,
  ⟨⟨"tribhuvan-sahkari-university-act-2025", "22", "(1)"⟩, ⟨"tribhuvan-sahkari-university-act-2025", "2", "(d)"⟩, "clauses (c) to (k) of section (2)"⟩,
  ⟨⟨"tribhuvan-sahkari-university-act-2025", "22", "(1)"⟩, ⟨"tribhuvan-sahkari-university-act-2025", "2", "(e)"⟩, "clauses (c) to (k) of section (2)"⟩,
  ⟨⟨"tribhuvan-sahkari-university-act-2025", "22", "(1)"⟩, ⟨"tribhuvan-sahkari-university-act-2025", "2", "(f)"⟩, "clauses (c) to (k) of section (2)"⟩,
  ⟨⟨"tribhuvan-sahkari-university-act-2025", "22", "(1)"⟩, ⟨"tribhuvan-sahkari-university-act-2025", "2", "(g)"⟩, "clauses (c) to (k) of section (2)"⟩,
  ⟨⟨"tribhuvan-sahkari-university-act-2025", "22", "(1)"⟩, ⟨"tribhuvan-sahkari-university-act-2025", "2", "(h)"⟩, "clauses (c) to (k) of section (2)"⟩,
  ⟨⟨"tribhuvan-sahkari-university-act-2025", "22", "(1)"⟩, ⟨"tribhuvan-sahkari-university-act-2025", "2", "(i)"⟩, "clauses (c) to (k) of section (2)"⟩,
  ⟨⟨"tribhuvan-sahkari-university-act-2025", "22", "(1)"⟩, ⟨"tribhuvan-sahkari-university-act-2025", "2", "(j)"⟩, "clauses (c) to (k) of section (2)"⟩,
  ⟨⟨"tribhuvan-sahkari-university-act-2025", "22", "(1)"⟩, ⟨"tribhuvan-sahkari-university-act-2025", "2", "(k)"⟩, "clauses (c) to (k) of section (2)"⟩,
  ⟨⟨"tribhuvan-sahkari-university-act-2025", "31", ""⟩, ⟨"tribhuvan-sahkari-university-act-2025", "20", "(k)"⟩, "clause (k) of section 20"⟩,
  ⟨⟨"tribhuvan-sahkari-university-act-2025", "36", "(2)"⟩, ⟨"tribhuvan-sahkari-university-act-2025", "20", "(k)"⟩, "clauses (c) to (k) of section 20"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TribhuvanSahkariUniversityAct2025
