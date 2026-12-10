import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianSuccessionAct1925

namespace IndiaLaw.Corpus.R.IndianSuccessionAct1925
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianSuccessionAct1925.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"indian-succession-act-1925", "390", ""⟩, ⟨"indian-succession-act-1925", "372", "(1)"⟩, "sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-succession-act-1925", "33", "(b)"⟩, ⟨"indian-succession-act-1925", "33A", ""⟩, "section 33A"⟩,
  ⟨⟨"indian-succession-act-1925", "53", "(a)"⟩, ⟨"indian-succession-act-1925", "53", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"indian-succession-act-1925", "53", "(a)"⟩, ⟨"indian-succession-act-1925", "53", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"indian-succession-act-1925", "57", "(a)"⟩, ⟨"indian-succession-act-1925", "57", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"indian-succession-act-1925", "101", "(a)"⟩, ⟨"indian-succession-act-1925", "101", "(b)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"indian-succession-act-1925", "101", "(a)"⟩, ⟨"indian-succession-act-1925", "101", "(c)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"indian-succession-act-1925", "101", "(a)"⟩, ⟨"indian-succession-act-1925", "101", "(d)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"indian-succession-act-1925", "307", "(2)(i)(a)"⟩, ⟨"indian-succession-act-1925", "307", "(ii)"⟩, "clause (i) or clause (ii)"⟩,
  ⟨⟨"indian-succession-act-1925", "307", "(3)"⟩, ⟨"indian-succession-act-1925", "307", "(2)(iii)"⟩, "clauses (i) and (iii) of sub-section (2)"⟩,
  ⟨⟨"indian-succession-act-1925", "307", "(3)"⟩, ⟨"indian-succession-act-1925", "307", "(2)(ii)"⟩, "clauses (ii) and (iii) of sub-section (2)"⟩,
  ⟨⟨"indian-succession-act-1925", "390", ""⟩, ⟨"indian-succession-act-1925", "390", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"indian-succession-act-1925", "390", ""⟩, ⟨"indian-succession-act-1925", "390", "(f)"⟩, "clause (f)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.IndianSuccessionAct1925
