import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelhiPoliceAct1978
import IndiaLaw.Corpus.A.DelhiRentControlAct1958
import IndiaLaw.Corpus.A.IndianEasementsAct1882
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.DelhiRentControlAct1958
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelhiPoliceAct1978.index, IndiaLaw.Corpus.A.DelhiRentControlAct1958.index, IndiaLaw.Corpus.A.IndianEasementsAct1882.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"delhi-rent-control-act-1958", "14", "(5)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "14", "(6)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)(e)"⟩, "clause (e)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"delhi-rent-control-act-1958", "5", "(4)(a)"⟩, ⟨"delhi-rent-control-act-1958", "5", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "6", "(2)(b)"⟩, ⟨"delhi-rent-control-act-1958", "3", "(d)"⟩, "clause (d) of section 3"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "12", "(b)(ii)"⟩, ⟨"delhi-rent-control-act-1958", "6", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 6"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "14", "(2)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(a)"⟩, "clause (a) of the proviso to sub-section (1)"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "14", "(4)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(b)"⟩, "clause (b) of the proviso to sub-section (1)"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "14", "(7)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(e)"⟩, "clause (e) of the proviso to sub-section (1)"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "14", "(8)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(g)"⟩, "clause (g) of the proviso to sub-section (1)"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "14", "(9)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(i)"⟩, "clause (i) of the proviso to sub-section (1)"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "14", "(10)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(j)"⟩, "clause (j) of the proviso to sub-section (1)"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "14", "(11)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(k)"⟩, "clause (k) of the proviso to sub-section (1)"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "15", "(1)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(a)"⟩, "clause (a) of the proviso to sub-section (1) of section 14"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "19", "(1)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(e)"⟩, "clause (e) of the proviso to sub-section (1) of section 14"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "20", "(1)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(g)"⟩, "clause (g) of the proviso to sub-section (1) of section 14"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "20", "(1)"⟩, ⟨"delhi-rent-control-act-1958", "20", "(f)"⟩, "clause (f) or clause (g)"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "20", "(1)"⟩, ⟨"delhi-rent-control-act-1958", "20", "(g)"⟩, "clause (f) or clause (g)"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "25B", "(1)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(e)"⟩, "clause (e) of the proviso to sub-section (1) of section 14"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "25B", "(5)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(c)"⟩, "clause (c) of the proviso to sub-section (1) of section 14"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "25B", "(10)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(e)"⟩, "clause (e) of the proviso to sub-section (1) of section 14"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "25C", "(2)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(e)"⟩, "clause (e) of the proviso to sub-section (1) of section 14"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "38A", "(2)(a)"⟩, ⟨"delhi-rent-control-act-1958", "38A", "(4)"⟩, "sub-section (4) of that section"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "47", "(2)(b)(i)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(e)"⟩, "clause (e) of the proviso to sub-section (1) of section 14"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "48", "(2)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(b)"⟩, "clause (b) of the proviso to sub-section (1) of section 14"⟩,
  ⟨⟨"delhi-rent-control-act-1958", "57", "(2)(d)"⟩, ⟨"delhi-rent-control-act-1958", "14", "(1)/proviso(e)"⟩, "clause (e) of the proviso to sub-section (1) of section 14"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.DelhiRentControlAct1958
