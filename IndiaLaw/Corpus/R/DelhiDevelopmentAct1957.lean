import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.DelhiDevelopmentAct1957
import IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957

namespace IndiaLaw.Corpus.R.DelhiDevelopmentAct1957
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.DelhiDevelopmentAct1957.index, IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"delhi-development-act-1957", "13", "(3)"⟩, ⟨"delhi-development-act-1957", "8", "(2)(d)"⟩, "clause (d) of sub-section (2) of section 8"⟩,
  ⟨⟨"delhi-development-act-1957", "31B", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "347A", ""⟩, "section 347A of the Delhi Municipal Corporation Act, 1957"⟩,
  ⟨⟨"delhi-development-act-1957", "31B", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "347C", ""⟩, "section 347A and section 347C of the Delhi Municipal Corporation Act, 1957"⟩,
  ⟨⟨"delhi-development-act-1957", "31D", "(2)"⟩, ⟨"delhi-municipal-corporation-act-1957", "347C", ""⟩, "section 347C of the Delhi Municipal Corporation Act, 1957"⟩,
  ⟨⟨"delhi-development-act-1957", "34", "(1)(i)"⟩, ⟨"delhi-development-act-1957", "49", "(2)"⟩, "sub-section (2) of section 49"⟩,
  ⟨⟨"delhi-development-act-1957", "37", "(2)(i)"⟩, ⟨"delhi-development-act-1957", "37", "(ii)"⟩, "clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.DelhiDevelopmentAct1957
