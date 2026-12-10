import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ManipurPanchayatiRajAct1994
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950

namespace IndiaLaw.Corpus.R.ManipurPanchayatiRajAct1994
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ManipurPanchayatiRajAct1994.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"manipur-panchayati-raj-act-1994", "13", "(4)"⟩, ⟨"manipur-panchayati-raj-act-1994", "3", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 3"⟩,
  ⟨⟨"manipur-panchayati-raj-act-1994", "16", "(2)"⟩, ⟨"manipur-panchayati-raj-act-1994", "16", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"manipur-panchayati-raj-act-1994", "49", "(b)"⟩, ⟨"manipur-panchayati-raj-act-1994", "49", "(c)"⟩, "clauses (b) and (c)"⟩,
  ⟨⟨"manipur-panchayati-raj-act-1994", "101", "(1)(b)"⟩, ⟨"manipur-panchayati-raj-act-1994", "101", "(e)"⟩, "clause (d) or clause (e)"⟩,
  ⟨⟨"manipur-panchayati-raj-act-1994", "101", "(1)(c)"⟩, ⟨"manipur-panchayati-raj-act-1994", "101", "(f)"⟩, "clause (f)"⟩,
  ⟨⟨"manipur-panchayati-raj-act-1994", "105", "(2)(h)"⟩, ⟨"manipur-panchayati-raj-act-1994", "105", "(1)(g)"⟩, "clause (g) of sub-section (1)"⟩,
  ⟨⟨"manipur-panchayati-raj-act-1994", "105", "(2)(k)"⟩, ⟨"manipur-panchayati-raj-act-1994", "38", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 38"⟩,
  ⟨⟨"manipur-panchayati-raj-act-1994", "105", "(2)(aa)"⟩, ⟨"manipur-panchayati-raj-act-1994", "76", "(1)(e)"⟩, "clauses (c) and (e) of sub-section (1) of section 76"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ManipurPanchayatiRajAct1994
