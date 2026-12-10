import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.Bnss
import IndiaLaw.Corpus.A.DamodarValleyCorporationAct1948
import IndiaLaw.Corpus.A.IndianForestAct1927

namespace IndiaLaw.Corpus.R.DamodarValleyCorporationAct1948
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.Bnss.index, IndiaLaw.Corpus.A.DamodarValleyCorporationAct1948.index, IndiaLaw.Corpus.A.IndianForestAct1927.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"damodar-valley-corporation-act-1948", "4", "(1A)"⟩, ⟨"damodar-valley-corporation-act-1948", "4", "(1)(c)"⟩, "clauses (c) and (e)"⟩,
  ⟨⟨"damodar-valley-corporation-act-1948", "4", "(1A)"⟩, ⟨"damodar-valley-corporation-act-1948", "4", "(1)(e)"⟩, "clauses (c) and (e)"⟩,
  ⟨⟨"damodar-valley-corporation-act-1948", "4", "(1B)"⟩, ⟨"damodar-valley-corporation-act-1948", "4", "(1)(c)"⟩, "clauses (c), (d) and (e)"⟩,
  ⟨⟨"damodar-valley-corporation-act-1948", "4", "(1B)"⟩, ⟨"damodar-valley-corporation-act-1948", "4", "(1)(d)"⟩, "clauses (c), (d) and (e)"⟩,
  ⟨⟨"damodar-valley-corporation-act-1948", "4", "(1B)"⟩, ⟨"damodar-valley-corporation-act-1948", "4", "(1)(e)"⟩, "clauses (c), (d) and (e)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"damodar-valley-corporation-act-1948", "4", "(1A)"⟩, ⟨"damodar-valley-corporation-act-1948", "4", "(1)(f)"⟩, "clauses (a), (b), (d) and (f) of sub-section (1)"⟩,
  ⟨⟨"damodar-valley-corporation-act-1948", "4", "(1B)"⟩, ⟨"damodar-valley-corporation-act-1948", "4", "(1)(f)"⟩, "clauses (a), (b) and (f) of sub-section (1)"⟩,
  ⟨⟨"damodar-valley-corporation-act-1948", "23", "(2)(a)(i)"⟩, ⟨"damodar-valley-corporation-act-1948", "23", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"damodar-valley-corporation-act-1948", "33", ""⟩, ⟨"damodar-valley-corporation-act-1948", "33", "(1)"⟩, "clause (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.DamodarValleyCorporationAct1948
