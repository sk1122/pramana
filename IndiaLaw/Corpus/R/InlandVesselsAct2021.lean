import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.IndianSuccessionAct1925
import IndiaLaw.Corpus.A.InlandVesselsAct2021
import IndiaLaw.Corpus.A.InlandWaterwaysAuthorityOfIndiaAct1985

namespace IndiaLaw.Corpus.R.InlandVesselsAct2021
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.IndianSuccessionAct1925.index, IndiaLaw.Corpus.A.InlandVesselsAct2021.index, IndiaLaw.Corpus.A.InlandWaterwaysAuthorityOfIndiaAct1985.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"inland-vessels-act-2021", "17", "(3)"⟩, ⟨"inland-vessels-act-2021", "17", "(1)(b)"⟩, "clauses (a) to (g) of sub-section (1)"⟩,
  ⟨⟨"inland-vessels-act-2021", "17", "(3)"⟩, ⟨"inland-vessels-act-2021", "17", "(1)(c)"⟩, "clauses (a) to (g) of sub-section (1)"⟩,
  ⟨⟨"inland-vessels-act-2021", "17", "(3)"⟩, ⟨"inland-vessels-act-2021", "17", "(1)(d)"⟩, "clauses (a) to (g) of sub-section (1)"⟩,
  ⟨⟨"inland-vessels-act-2021", "17", "(3)"⟩, ⟨"inland-vessels-act-2021", "17", "(1)(e)"⟩, "clauses (a) to (g) of sub-section (1)"⟩,
  ⟨⟨"inland-vessels-act-2021", "17", "(3)"⟩, ⟨"inland-vessels-act-2021", "17", "(1)(f)"⟩, "clauses (a) to (g) of sub-section (1)"⟩,
  ⟨⟨"inland-vessels-act-2021", "106", "(2)(m)"⟩, ⟨"inland-vessels-act-2021", "18", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 18"⟩,
  ⟨⟨"inland-vessels-act-2021", "106", "(2)(zq)"⟩, ⟨"inland-vessels-act-2021", "59", "(g)"⟩, "clauses (a) to (g) of section 59"⟩,
  ⟨⟨"inland-vessels-act-2021", "106", "(2)(zs)"⟩, ⟨"inland-vessels-act-2021", "68", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 68"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.InlandVesselsAct2021
