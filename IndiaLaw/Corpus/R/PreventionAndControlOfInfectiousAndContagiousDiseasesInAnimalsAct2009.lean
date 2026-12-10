import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.PreventionAndControlOfInfectiousAndContagiousDiseasesInAnimalsAct2009
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.PreventionAndControlOfInfectiousAndContagiousDiseasesInAnimalsAct2009
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.PreventionAndControlOfInfectiousAndContagiousDiseasesInAnimalsAct2009.index, IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"prevention-and-control-of-infectious-and-contagious-diseases-in-animals-act-2009", "2", "(a)"⟩, ⟨"prevention-and-control-of-infectious-and-contagious-diseases-in-animals-act-2009", "34A", ""⟩, "section 34A"⟩,
  ⟨⟨"prevention-and-control-of-infectious-and-contagious-diseases-in-animals-act-2009", "2", "(ab)"⟩, ⟨"prevention-and-control-of-infectious-and-contagious-diseases-in-animals-act-2009", "34B", ""⟩, "section 34B"⟩,
  ⟨⟨"prevention-and-control-of-infectious-and-contagious-diseases-in-animals-act-2009", "2", "(q)"⟩, ⟨"prevention-and-control-of-infectious-and-contagious-diseases-in-animals-act-2009", "3", "(b)"⟩, "clause (b) of section 3"⟩,
  ⟨⟨"prevention-and-control-of-infectious-and-contagious-diseases-in-animals-act-2009", "29", "(3)"⟩, ⟨"prevention-and-control-of-infectious-and-contagious-diseases-in-animals-act-2009", "34A", ""⟩, "section 34A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.PreventionAndControlOfInfectiousAndContagiousDiseasesInAnimalsAct2009
