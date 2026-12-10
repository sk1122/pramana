import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AirPreventionAndControlOfPollutionAct1981
import IndiaLaw.Corpus.A.NationalGreenTribunalAct2010

namespace IndiaLaw.Corpus.R.AirPreventionAndControlOfPollutionAct1981
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AirPreventionAndControlOfPollutionAct1981.index, IndiaLaw.Corpus.A.NationalGreenTribunalAct2010.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"air-prevention-and-control-of-pollution-act-1981", "47", "(3)(a)"⟩, ⟨"air-prevention-and-control-of-pollution-act-1981", "47", "(2)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"air-prevention-and-control-of-pollution-act-1981", "54", "(3)"⟩, ⟨"air-prevention-and-control-of-pollution-act-1981", "54", "(2)(aa)"⟩, "clause (aa) thereof"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"air-prevention-and-control-of-pollution-act-1981", "14", "(4)"⟩, ⟨"air-prevention-and-control-of-pollution-act-1981", "14", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"air-prevention-and-control-of-pollution-act-1981", "43", "(2)"⟩, ⟨"air-prevention-and-control-of-pollution-act-1981", "43", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"air-prevention-and-control-of-pollution-act-1981", "54", "(2)(aa)"⟩, ⟨"air-prevention-and-control-of-pollution-act-1981", "7", "(7)"⟩, "sub-section (7) of section 7"⟩,
  ⟨⟨"air-prevention-and-control-of-pollution-act-1981", "54", "(2)(h)"⟩, ⟨"air-prevention-and-control-of-pollution-act-1981", "14", "(3)"⟩, "sub-section (3) of section 14"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AirPreventionAndControlOfPollutionAct1981
