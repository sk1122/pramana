import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CinematographAct1952
import IndiaLaw.Corpus.A.CopyrightAct1957
import IndiaLaw.Corpus.A.InformationTechnologyAct2000

namespace IndiaLaw.Corpus.R.CinematographAct1952
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CinematographAct1952.index, IndiaLaw.Corpus.A.CopyrightAct1957.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"cinematograph-act-1952", "5A", "(1)(a)"⟩, ⟨"cinematograph-act-1952", "4", "(1)(i)"⟩, "clause (i) of sub-section (1) of section 4"⟩,
  ⟨⟨"cinematograph-act-1952", "5A", "(1)(a)"⟩, ⟨"cinematograph-act-1952", "5A", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"cinematograph-act-1952", "6", "(2)(a)"⟩, ⟨"cinematograph-act-1952", "6", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"cinematograph-act-1952", "6", "(3)"⟩, ⟨"cinematograph-act-1952", "6", "(2)(b)"⟩, "clause (a) or clause (b) of sub-section (2)"⟩,
  ⟨⟨"cinematograph-act-1952", "6", "(4)"⟩, ⟨"cinematograph-act-1952", "6", "(2)(c)"⟩, "clause (c) of sub-section (2)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CinematographAct1952
