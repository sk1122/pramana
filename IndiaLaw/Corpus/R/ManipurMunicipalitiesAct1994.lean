import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CattleTrespassAct1871
import IndiaLaw.Corpus.A.ManipurMunicipalitiesAct1994
import IndiaLaw.Corpus.A.ManipurPanchayatiRajAct1994
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950

namespace IndiaLaw.Corpus.R.ManipurMunicipalitiesAct1994
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CattleTrespassAct1871.index, IndiaLaw.Corpus.A.ManipurMunicipalitiesAct1994.index, IndiaLaw.Corpus.A.ManipurPanchayatiRajAct1994.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"manipur-municipalities-act-1994", "30", ""⟩, ⟨"manipur-municipalities-act-1994", "30", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "30", ""⟩, ⟨"manipur-municipalities-act-1994", "29", "(2)(b)"⟩, "clause (b), (c), (d) or (e) of sub-section (2) of section 29"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "30", ""⟩, ⟨"manipur-municipalities-act-1994", "29", "(2)(c)"⟩, "clause (b), (c), (d) or (e) of sub-section (2) of section 29"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "30", ""⟩, ⟨"manipur-municipalities-act-1994", "29", "(2)(d)"⟩, "clause (b), (c), (d) or (e) of sub-section (2) of section 29"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "30", ""⟩, ⟨"manipur-municipalities-act-1994", "29", "(2)(e)"⟩, "clause (b), (c), (d) or (e) of sub-section (2) of section 29"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "86", "(2)"⟩, ⟨"manipur-municipalities-act-1994", "86", "(1)(b)"⟩, "clause (a), (b), (c) or (d) of sub-section (1)"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "86", "(2)"⟩, ⟨"manipur-municipalities-act-1994", "86", "(1)(c)"⟩, "clause (a), (b), (c) or (d) of sub-section (1)"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "86", "(2)"⟩, ⟨"manipur-municipalities-act-1994", "86", "(1)(d)"⟩, "clause (a), (b), (c) or (d) of sub-section (1)"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "87", "(1)"⟩, ⟨"manipur-municipalities-act-1994", "86", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 86"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "158", "(2)"⟩, ⟨"manipur-municipalities-act-1994", "158", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ManipurMunicipalitiesAct1994
