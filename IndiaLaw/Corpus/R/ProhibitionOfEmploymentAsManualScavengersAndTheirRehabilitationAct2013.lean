import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CantonmentsAct2006
import IndiaLaw.Corpus.A.ProhibitionOfEmploymentAsManualScavengersAndTheirRehabilitationAct2013
import IndiaLaw.Corpus.A.RailwaysAct1989

namespace IndiaLaw.Corpus.R.ProhibitionOfEmploymentAsManualScavengersAndTheirRehabilitationAct2013
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CantonmentsAct2006.index, IndiaLaw.Corpus.A.ProhibitionOfEmploymentAsManualScavengersAndTheirRehabilitationAct2013.index, IndiaLaw.Corpus.A.RailwaysAct1989.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"prohibition-of-employment-as-manual-scavengers-and-their-rehabilitation-act-2013", "36", "(2)(a)"⟩, ⟨"prohibition-of-employment-as-manual-scavengers-and-their-rehabilitation-act-2013", "2", "(1)(d)"⟩, "clause (d) of sub-section (1) of section 2"⟩,
  ⟨⟨"prohibition-of-employment-as-manual-scavengers-and-their-rehabilitation-act-2013", "36", "(2)(i)"⟩, ⟨"prohibition-of-employment-as-manual-scavengers-and-their-rehabilitation-act-2013", "13", "(1)(a)(ii)"⟩, "sub-clause (ii) of clause (a) of sub-section (1) of section 13"⟩,
  ⟨⟨"prohibition-of-employment-as-manual-scavengers-and-their-rehabilitation-act-2013", "36", "(2)(j)"⟩, ⟨"prohibition-of-employment-as-manual-scavengers-and-their-rehabilitation-act-2013", "20", "(2)(e)"⟩, "clause (e) of sub-section (2) of section 20"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ProhibitionOfEmploymentAsManualScavengersAndTheirRehabilitationAct2013
