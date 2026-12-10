import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ArbitrationAndConciliationAct1996
import IndiaLaw.Corpus.A.InterestAct1978

namespace IndiaLaw.Corpus.R.ArbitrationAndConciliationAct1996
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ArbitrationAndConciliationAct1996.index, IndiaLaw.Corpus.A.InterestAct1978.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"arbitration-and-conciliation-act-1996", "31", "(8)"⟩, ⟨"arbitration-and-conciliation-act-1996", "31", "(3)(a)"⟩, "clause (a)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"arbitration-and-conciliation-act-1996", "8", "(3)"⟩, ⟨"arbitration-and-conciliation-act-1996", "8A", ""⟩, "section 8A and section 8B"⟩,
  ⟨⟨"arbitration-and-conciliation-act-1996", "8", "(2)(g)"⟩, ⟨"arbitration-and-conciliation-act-1996", "8", "(iii)"⟩, "clauses (iii), (iv) and (v)"⟩,
  ⟨⟨"arbitration-and-conciliation-act-1996", "8", "(2)(g)"⟩, ⟨"arbitration-and-conciliation-act-1996", "8", "(iv)"⟩, "clauses (iii), (iv) and (v)"⟩,
  ⟨⟨"arbitration-and-conciliation-act-1996", "8", "(2)(g)"⟩, ⟨"arbitration-and-conciliation-act-1996", "8", "(v)"⟩, "clauses (iii), (iv) and (v)"⟩,
  ⟨⟨"arbitration-and-conciliation-act-1996", "8B", "(2)(g)"⟩, ⟨"arbitration-and-conciliation-act-1996", "8B", "(iii)"⟩, "clauses (iii), (iv) and (v)"⟩,
  ⟨⟨"arbitration-and-conciliation-act-1996", "8B", "(2)(g)"⟩, ⟨"arbitration-and-conciliation-act-1996", "8B", "(iv)"⟩, "clauses (iii), (iv) and (v)"⟩,
  ⟨⟨"arbitration-and-conciliation-act-1996", "8B", "(2)(g)"⟩, ⟨"arbitration-and-conciliation-act-1996", "8B", "(v)"⟩, "clauses (iii), (iv) and (v)"⟩,
  ⟨⟨"arbitration-and-conciliation-act-1996", "31", "(6)"⟩, ⟨"interest-act-1978", "2", ""⟩, "clause (b) of section 2 of the Interest Act, 1978"⟩,
  ⟨⟨"arbitration-and-conciliation-act-1996", "43G", "(2)"⟩, ⟨"arbitration-and-conciliation-act-1996", "43G", "(1)(d)"⟩, "clauses (d) and (e) of that sub-section"⟩,
  ⟨⟨"arbitration-and-conciliation-act-1996", "43G", "(2)"⟩, ⟨"arbitration-and-conciliation-act-1996", "43G", "(1)(e)"⟩, "clauses (d) and (e) of that sub-section"⟩,
  ⟨⟨"arbitration-and-conciliation-act-1996", "48", "(3)"⟩, ⟨"arbitration-and-conciliation-act-1996", "48", "(1)(e)"⟩, "clause (e) of sub-section (1)"⟩,
  ⟨⟨"arbitration-and-conciliation-act-1996", "78", "(2)(c)"⟩, ⟨"arbitration-and-conciliation-act-1996", "64", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 64"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.ArbitrationAndConciliationAct1996
