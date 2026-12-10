import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelhiDevelopmentAct1957
import IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.NationalCapitalTerritoryOfDelhiLawsSpecialProvisionsSecondAct2011

namespace IndiaLaw.Corpus.R.NationalCapitalTerritoryOfDelhiLawsSpecialProvisionsSecondAct2011
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelhiDevelopmentAct1957.index, IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.NationalCapitalTerritoryOfDelhiLawsSpecialProvisionsSecondAct2011.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "2", "(1)(a)"⟩, ⟨"delhi-municipal-corporation-act-1957", "481", ""⟩, "section 481 of the Delhi Municipal Corporation Act, 1957"⟩,
  ⟨⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "8", ""⟩, ⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "3", ""⟩, "section 3"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.NationalCapitalTerritoryOfDelhiLawsSpecialProvisionsSecondAct2011
