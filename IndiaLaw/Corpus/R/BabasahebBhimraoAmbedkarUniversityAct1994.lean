import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BabasahebBhimraoAmbedkarUniversityAct1994

namespace IndiaLaw.Corpus.R.BabasahebBhimraoAmbedkarUniversityAct1994
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BabasahebBhimraoAmbedkarUniversityAct1994.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(5)(i)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(iv)"⟩, "sub-clause (iv)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(7)(i)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(1)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "28", "(2)"⟩, "sub-section (2) of section 28"⟩,
  ⟨⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "43", "(2)"⟩, ⟨"babasaheb-bhimrao-ambedkar-university-act-1994", "28", "(1)(n)"⟩, "clause (n) of sub-section (1) thereof"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.BabasahebBhimraoAmbedkarUniversityAct1994
