import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.PharmacyAct1948
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.PharmacyAct1948
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.PharmacyAct1948.index, IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"pharmacy-act-1948", "26A", "(4)"⟩, ⟨"bns", "2", "(28)"⟩, "clause (28) of section 2"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"pharmacy-act-1948", "2", "(f)(i)"⟩, ⟨"pharmacy-act-1948", "2", "(ii)"⟩, "sub-clause (i) or sub-clause (ii)"⟩,
  ⟨⟨"pharmacy-act-1948", "3", "(f)"⟩, ⟨"pharmacy-act-1948", "3", "(g)"⟩, "clause (g)"⟩,
  ⟨⟨"pharmacy-act-1948", "7", "(3)"⟩, ⟨"pharmacy-act-1948", "3", "(g)"⟩, "clause (a), (c) or (g) of section 3"⟩,
  ⟨⟨"pharmacy-act-1948", "19", "(e)"⟩, ⟨"pharmacy-act-1948", "20", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 20"⟩,
  ⟨⟨"pharmacy-act-1948", "32", "(1)(a)"⟩, ⟨"pharmacy-act-1948", "32", "(c)"⟩, "clause (a) or clause (c)"⟩,
  ⟨⟨"pharmacy-act-1948", "32A", "(1)(d)"⟩, ⟨"pharmacy-act-1948", "2", "(f)(iii)"⟩, "sub-clause (iii) of clause (f) of section 2"⟩,
  ⟨⟨"pharmacy-act-1948", "32A", "(3)"⟩, ⟨"pharmacy-act-1948", "31", "(d)"⟩, "clause (d) of section 31"⟩,
  ⟨⟨"pharmacy-act-1948", "32B", "(1)(a)"⟩, ⟨"pharmacy-act-1948", "31", "(c)"⟩, "clause (a) or clause (c) of section 31"⟩,
  ⟨⟨"pharmacy-act-1948", "36", "(1)(i)"⟩, ⟨"pharmacy-act-1948", "36", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"pharmacy-act-1948", "36", "(1)(i)"⟩, ⟨"pharmacy-act-1948", "36", "(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"pharmacy-act-1948", "40", "(4)"⟩, ⟨"pharmacy-act-1948", "40", "(3)"⟩, "sub-section (1) or sub-section (2) or sub-section (3)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PharmacyAct1948
