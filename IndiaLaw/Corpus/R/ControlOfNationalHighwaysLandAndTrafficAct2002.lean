import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ControlOfNationalHighwaysLandAndTrafficAct2002
import IndiaLaw.Corpus.A.NationalHighwaysAct1956
import IndiaLaw.Corpus.A.NationalHighwaysAuthorityOfIndiaAct1988

namespace IndiaLaw.Corpus.R.ControlOfNationalHighwaysLandAndTrafficAct2002
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ControlOfNationalHighwaysLandAndTrafficAct2002.index, IndiaLaw.Corpus.A.NationalHighwaysAct1956.index, IndiaLaw.Corpus.A.NationalHighwaysAuthorityOfIndiaAct1988.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"control-of-national-highways-land-and-traffic-act-2002", "26", "(8)(a)"⟩, ⟨"control-of-national-highways-land-and-traffic-act-2002", "26", "(9)(b)"⟩, "clause (a) or clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"control-of-national-highways-land-and-traffic-act-2002", "17", "(a)"⟩, ⟨"control-of-national-highways-land-and-traffic-act-2002", "17", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"control-of-national-highways-land-and-traffic-act-2002", "22", ""⟩, ⟨"control-of-national-highways-land-and-traffic-act-2002", "3", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 3"⟩,
  ⟨⟨"control-of-national-highways-land-and-traffic-act-2002", "50", "(2)(l)"⟩, ⟨"control-of-national-highways-land-and-traffic-act-2002", "26", "(9)(d)"⟩, "clause (d) of sub-section (9) of section 26"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ControlOfNationalHighwaysLandAndTrafficAct2002
