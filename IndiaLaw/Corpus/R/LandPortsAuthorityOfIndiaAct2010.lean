import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.LandPortsAuthorityOfIndiaAct2010
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934

namespace IndiaLaw.Corpus.R.LandPortsAuthorityOfIndiaAct2010
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.LandPortsAuthorityOfIndiaAct2010.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"land-ports-authority-of-india-act-2010", "3", "(4)"⟩, ⟨"land-ports-authority-of-india-act-2010", "3", "(3)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"land-ports-authority-of-india-act-2010", "32", "(1)(a)"⟩, ⟨"land-ports-authority-of-india-act-2010", "32", "(2)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"land-ports-authority-of-india-act-2010", "32", "(3)(a)"⟩, ⟨"land-ports-authority-of-india-act-2010", "32", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"land-ports-authority-of-india-act-2010", "6", "(a)"⟩, ⟨"land-ports-authority-of-india-act-2010", "4", "(e)"⟩, "clause (e) of that section"⟩,
  ⟨⟨"land-ports-authority-of-india-act-2010", "35", "(2)(d)"⟩, ⟨"land-ports-authority-of-india-act-2010", "19", "(1)"⟩, "sub-section (1) of section 19"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.LandPortsAuthorityOfIndiaAct2010
