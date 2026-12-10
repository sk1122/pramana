import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.EssentialCommoditiesAct1955
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.PreventionOfCorruptionAct1988

namespace IndiaLaw.Corpus.R.PreventionOfCorruptionAct1988
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.EssentialCommoditiesAct1955.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.PreventionOfCorruptionAct1988.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"prevention-of-corruption-act-1988", "6", "(1)"⟩, ⟨"essential-commodities-act-1955", "12A", ""⟩, "sub-section (1) of section 12A of the Essential Commodities Act, 1955"⟩,
  ⟨⟨"prevention-of-corruption-act-1988", "6", "(2)"⟩, ⟨"essential-commodities-act-1955", "452", ""⟩, "section 452 of the said Code"⟩,
  ⟨⟨"prevention-of-corruption-act-1988", "16", ""⟩, ⟨"prevention-of-corruption-act-1988", "13", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 13"⟩,
  ⟨⟨"prevention-of-corruption-act-1988", "17", "(c)"⟩, ⟨"prevention-of-corruption-act-1988", "13", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 13"⟩,
  ⟨⟨"prevention-of-corruption-act-1988", "17E", ""⟩, ⟨"prevention-of-corruption-act-1988", "17D", ""⟩, "sub-section (2) of section 17D"⟩,
  ⟨⟨"prevention-of-corruption-act-1988", "17F", "(1)"⟩, ⟨"prevention-of-corruption-act-1988", "17D", ""⟩, "section 17D"⟩,
  ⟨⟨"prevention-of-corruption-act-1988", "17F", "(2)"⟩, ⟨"prevention-of-corruption-act-1988", "17D", ""⟩, "section 17D"⟩,
  ⟨⟨"prevention-of-corruption-act-1988", "22", "(c)"⟩, ⟨"prevention-of-corruption-act-1988", "22", "(1)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"prevention-of-corruption-act-1988", "22", "(c)"⟩, ⟨"prevention-of-corruption-act-1988", "22", "(2)"⟩, "sub-section (1) or sub-section (2)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 5 := by decide +kernel

end IndiaLaw.Corpus.R.PreventionOfCorruptionAct1988
