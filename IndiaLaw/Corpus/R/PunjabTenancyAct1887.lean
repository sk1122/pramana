import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NorthernIndiaCanalAndDrainageAct1873
import IndiaLaw.Corpus.A.PunjabTenancyAct1887

namespace IndiaLaw.Corpus.R.PunjabTenancyAct1887
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NorthernIndiaCanalAndDrainageAct1873.index, IndiaLaw.Corpus.A.PunjabTenancyAct1887.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"punjab-tenancy-act-1887", "76", "(1)(d)"⟩, ⟨"punjab-tenancy-act-1887", "45", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "76", "(1)(g)(i)"⟩, ⟨"punjab-tenancy-act-1887", "45", "(5)"⟩, "sub-section (5)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"punjab-tenancy-act-1887", "4", "(11)(b)"⟩, ⟨"punjab-tenancy-act-1887", "4", "(i)"⟩, "clauses (i) and (j)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "4", "(11)(b)"⟩, ⟨"punjab-tenancy-act-1887", "4", "(j)"⟩, "clauses (i) and (j)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "5", "(1)(a)"⟩, ⟨"punjab-tenancy-act-1887", "5", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "13", "(1)(a)"⟩, ⟨"punjab-tenancy-act-1887", "13", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "13", "(1)(a)"⟩, ⟨"punjab-tenancy-act-1887", "13", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "13", "(2)"⟩, ⟨"punjab-tenancy-act-1887", "13", "(1)(b)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "13", "(2)"⟩, ⟨"punjab-tenancy-act-1887", "13", "(1)(c)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "13", "(2)"⟩, ⟨"punjab-tenancy-act-1887", "13", "(1)(d)"⟩, "clause (d) of that sub-section"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "22", "(1)(b)"⟩, ⟨"punjab-tenancy-act-1887", "22", "(d)"⟩, "clauses (b) , (c) and (d) of that sub-section"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "43", ""⟩, ⟨"punjab-tenancy-act-1887", "43", "(a)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "43", ""⟩, ⟨"punjab-tenancy-act-1887", "43", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "59", "(1)(a)"⟩, ⟨"punjab-tenancy-act-1887", "59", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "59", "(1)(a)"⟩, ⟨"punjab-tenancy-act-1887", "59", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "79", "(3)"⟩, ⟨"punjab-tenancy-act-1887", "79", "(2)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "112", "(a)"⟩, ⟨"punjab-tenancy-act-1887", "112", "(1)"⟩, "clauses (1), (2), (4), (5), (6) and (7)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "112", "(a)"⟩, ⟨"punjab-tenancy-act-1887", "112", "(2)"⟩, "clauses (1), (2), (4), (5), (6) and (7)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "112", "(a)"⟩, ⟨"punjab-tenancy-act-1887", "112", "(4)"⟩, "clauses (1), (2), (4), (5), (6) and (7)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "112", "(a)"⟩, ⟨"punjab-tenancy-act-1887", "112", "(5)"⟩, "clauses (1), (2), (4), (5), (6) and (7)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "112", "(a)"⟩, ⟨"punjab-tenancy-act-1887", "112", "(6)"⟩, "clauses (1), (2), (4), (5), (6) and (7)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "112", "(a)"⟩, ⟨"punjab-tenancy-act-1887", "112", "(7)"⟩, "clauses (1), (2), (4), (5), (6) and (7)"⟩,
  ⟨⟨"punjab-tenancy-act-1887", "112", "(a)"⟩, ⟨"punjab-tenancy-act-1887", "67", "(1)"⟩, "sub-section (1) of section 67"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PunjabTenancyAct1887
