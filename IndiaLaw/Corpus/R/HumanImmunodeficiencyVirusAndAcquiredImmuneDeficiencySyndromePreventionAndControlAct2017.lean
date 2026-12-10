import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.HumanImmunodeficiencyVirusAndAcquiredImmuneDeficiencySyndromePreventionAndControlAct2017
import IndiaLaw.Corpus.A.ProtectionOfWomenFromDomesticViolenceAct2005

namespace IndiaLaw.Corpus.R.HumanImmunodeficiencyVirusAndAcquiredImmuneDeficiencySyndromePreventionAndControlAct2017
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.HumanImmunodeficiencyVirusAndAcquiredImmuneDeficiencySyndromePreventionAndControlAct2017.index, IndiaLaw.Corpus.A.ProtectionOfWomenFromDomesticViolenceAct2005.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"human-immunodeficiency-virus-and-acquired-immune-deficiency-syndrome-prevention-and-control-act-2017", "3", "(l)"⟩, ⟨"human-immunodeficiency-virus-and-acquired-immune-deficiency-syndrome-prevention-and-control-act-2017", "3", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"human-immunodeficiency-virus-and-acquired-immune-deficiency-syndrome-prevention-and-control-act-2017", "49", "(2)(b)"⟩, ⟨"human-immunodeficiency-virus-and-acquired-immune-deficiency-syndrome-prevention-and-control-act-2017", "23", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 23"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.HumanImmunodeficiencyVirusAndAcquiredImmuneDeficiencySyndromePreventionAndControlAct2017
