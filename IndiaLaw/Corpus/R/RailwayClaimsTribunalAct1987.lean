import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.RailwayClaimsTribunalAct1987
import IndiaLaw.Corpus.A.RailwaysAct1989

namespace IndiaLaw.Corpus.R.RailwayClaimsTribunalAct1987
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.RailwayClaimsTribunalAct1987.index, IndiaLaw.Corpus.A.RailwaysAct1989.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"railway-claims-tribunal-act-1987", "16", "(2)"⟩, ⟨"railway-claims-tribunal-act-1987", "13", "(1)(a)(ii)"⟩, "sub-clause (ii) of clause (a) of sub-section (1)"⟩,
  ⟨⟨"railway-claims-tribunal-act-1987", "17", "(1)(b)"⟩, ⟨"railway-claims-tribunal-act-1987", "13", "(1)(a)(ii)"⟩, "sub-clause (ii) of clause (a) of sub-section (1)"⟩,
  ⟨⟨"railway-claims-tribunal-act-1987", "24", "(1)"⟩, ⟨"railway-claims-tribunal-act-1987", "13", "(1A)"⟩, "sub-section (1A)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"railway-claims-tribunal-act-1987", "17", "(1)(c)"⟩, ⟨"railway-claims-tribunal-act-1987", "13", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 13"⟩,
  ⟨⟨"railway-claims-tribunal-act-1987", "24", "(1)"⟩, ⟨"railway-claims-tribunal-act-1987", "24", "(1A)"⟩, "sub-section (1A)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.RailwayClaimsTribunalAct1987
