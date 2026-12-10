import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.MahatmaGandhiAntarrashtriyaHindiVishwavidyalayaAct1996

namespace IndiaLaw.Corpus.R.MahatmaGandhiAntarrashtriyaHindiVishwavidyalayaAct1996
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.MahatmaGandhiAntarrashtriyaHindiVishwavidyalayaAct1996.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"mahatma-gandhi-antarrashtriya-hindi-vishwavidyalaya-act-1996", "44", "(6)(i)"⟩, ⟨"mahatma-gandhi-antarrashtriya-hindi-vishwavidyalaya-act-1996", "44", "(v)"⟩, "sub-clause (v)"⟩,
  ⟨⟨"mahatma-gandhi-antarrashtriya-hindi-vishwavidyalaya-act-1996", "44", "(4)"⟩, ⟨"mahatma-gandhi-antarrashtriya-hindi-vishwavidyalaya-act-1996", "44", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"mahatma-gandhi-antarrashtriya-hindi-vishwavidyalaya-act-1996", "45", "(7)(i)"⟩, ⟨"mahatma-gandhi-antarrashtriya-hindi-vishwavidyalaya-act-1996", "45", "(ii)"⟩, "sub-clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MahatmaGandhiAntarrashtriyaHindiVishwavidyalayaAct1996
