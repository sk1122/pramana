import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.MajorPortAuthoritiesAct2021
import IndiaLaw.Corpus.A.NegotiableInstrumentsAct1881

namespace IndiaLaw.Corpus.R.MajorPortAuthoritiesAct2021
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.MajorPortAuthoritiesAct2021.index, IndiaLaw.Corpus.A.NegotiableInstrumentsAct1881.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"major-port-authorities-act-2021", "48", "(1)(a)"⟩, ⟨"major-port-authorities-act-2021", "48", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"major-port-authorities-act-2021", "4", "(3)"⟩, ⟨"major-port-authorities-act-2021", "3", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 3"⟩,
  ⟨⟨"major-port-authorities-act-2021", "6", "(4)"⟩, ⟨"major-port-authorities-act-2021", "3", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 3"⟩,
  ⟨⟨"major-port-authorities-act-2021", "43", "(1)(a)(i)"⟩, ⟨"major-port-authorities-act-2021", "3", "(1)(f)"⟩, "clauses (d), (e) and (f) of sub-section (1) of section 3"⟩,
  ⟨⟨"major-port-authorities-act-2021", "48", "(2)(b)"⟩, ⟨"major-port-authorities-act-2021", "48", "(3)(b)"⟩, "clause (b) of sub-section (3)"⟩,
  ⟨⟨"major-port-authorities-act-2021", "48", "(2)(c)"⟩, ⟨"major-port-authorities-act-2021", "48", "(3)(b)"⟩, "clause (b) of sub-section (3)"⟩,
  ⟨⟨"major-port-authorities-act-2021", "71", "(2)(o)"⟩, ⟨"major-port-authorities-act-2021", "58", "(3)(d)"⟩, "clause (d) of sub-section (3) of section 58"⟩,
  ⟨⟨"major-port-authorities-act-2021", "72", "(2)(e)"⟩, ⟨"major-port-authorities-act-2021", "24", "(3)"⟩, "sub-section (3) of section 24"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MajorPortAuthoritiesAct2021
