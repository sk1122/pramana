import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AirportsAuthorityOfIndiaAct1994
import IndiaLaw.Corpus.A.AirportsEconomicRegulatoryAuthorityOfIndiaAct2008
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934

namespace IndiaLaw.Corpus.R.AirportsAuthorityOfIndiaAct1994
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AirportsAuthorityOfIndiaAct1994.index, IndiaLaw.Corpus.A.AirportsEconomicRegulatoryAuthorityOfIndiaAct2008.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"airports-authority-of-india-act-1994", "39", "(1)(a)"⟩, ⟨"airports-authority-of-india-act-1994", "39", "(2)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"airports-authority-of-india-act-1994", "39", "(3)(a)"⟩, ⟨"airports-authority-of-india-act-1994", "39", "(2)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"airports-authority-of-india-act-1994", "42", "(3)"⟩, ⟨"airports-authority-of-india-act-1994", "42", "(2)(h)"⟩, "clauses (h) to (o)"⟩,
  ⟨⟨"airports-authority-of-india-act-1994", "42", "(3)"⟩, ⟨"airports-authority-of-india-act-1994", "42", "(2)(i)"⟩, "clauses (h) to (o)"⟩,
  ⟨⟨"airports-authority-of-india-act-1994", "42", "(3)"⟩, ⟨"airports-authority-of-india-act-1994", "42", "(2)(j)"⟩, "clauses (h) to (o)"⟩,
  ⟨⟨"airports-authority-of-india-act-1994", "42", "(3)"⟩, ⟨"airports-authority-of-india-act-1994", "42", "(2)(k)"⟩, "clauses (h) to (o)"⟩,
  ⟨⟨"airports-authority-of-india-act-1994", "42", "(3)"⟩, ⟨"airports-authority-of-india-act-1994", "42", "(2)(l)"⟩, "clauses (h) to (o)"⟩,
  ⟨⟨"airports-authority-of-india-act-1994", "42", "(3)"⟩, ⟨"airports-authority-of-india-act-1994", "42", "(2)(m)"⟩, "clauses (h) to (o)"⟩,
  ⟨⟨"airports-authority-of-india-act-1994", "42", "(3)"⟩, ⟨"airports-authority-of-india-act-1994", "42", "(2)(n)"⟩, "clauses (h) to (o)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"airports-authority-of-india-act-1994", "6", "(a)"⟩, ⟨"airports-authority-of-india-act-1994", "4", "(e)"⟩, "clause (e) of that section"⟩,
  ⟨⟨"airports-authority-of-india-act-1994", "28D", "(1)"⟩, ⟨"airports-authority-of-india-act-1994", "28C", "(2)(b)(ii)"⟩, "sub-clause (ii) of clause (b) of sub-section (2) of section 28C"⟩,
  ⟨⟨"airports-authority-of-india-act-1994", "41", "(2)(f)"⟩, ⟨"airports-authority-of-india-act-1994", "24", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 24"⟩,
  ⟨⟨"airports-authority-of-india-act-1994", "42", "(3)"⟩, ⟨"airports-authority-of-india-act-1994", "42", "(o)"⟩, "clauses (h) to (o)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AirportsAuthorityOfIndiaAct1994
