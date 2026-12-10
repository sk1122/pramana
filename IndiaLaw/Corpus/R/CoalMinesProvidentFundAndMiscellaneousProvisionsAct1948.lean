import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CoalMinesProvidentFundAndMiscellaneousProvisionsAct1948
import IndiaLaw.Corpus.A.ProvincialInsolvencyAct1920

namespace IndiaLaw.Corpus.R.CoalMinesProvidentFundAndMiscellaneousProvisionsAct1948
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CoalMinesProvidentFundAndMiscellaneousProvisionsAct1948.index, IndiaLaw.Corpus.A.ProvincialInsolvencyAct1920.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "2", "(fb)"⟩, ⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "3G", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "3G", "(3)"⟩, ⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "3G", "(2)(a)"⟩, "clause (a)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "2", "(fb)"⟩, ⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "3E", ""⟩, "sub-section (2) of section 3E"⟩,
  ⟨⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "2", "(fb)(i)"⟩, ⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "3E", ""⟩, "sub-section (1) of section 3E"⟩,
  ⟨⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "3A", "(2)"⟩, ⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "3E", ""⟩, "section 3E and section 3G"⟩,
  ⟨⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "12", "(2)"⟩, ⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "3E", ""⟩, "section 3E"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 4 := by decide +kernel

end IndiaLaw.Corpus.R.CoalMinesProvidentFundAndMiscellaneousProvisionsAct1948
