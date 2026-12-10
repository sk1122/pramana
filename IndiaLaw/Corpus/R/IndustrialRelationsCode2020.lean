import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ApprenticesAct1961
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.IndustrialRelationsCode2020
import IndiaLaw.Corpus.A.InsuranceAct1938
import IndiaLaw.Corpus.A.RailwaysAct1989
import IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989

namespace IndiaLaw.Corpus.R.IndustrialRelationsCode2020
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ApprenticesAct1961.index, IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.IndustrialRelationsCode2020.index, IndiaLaw.Corpus.A.InsuranceAct1938.index, IndiaLaw.Corpus.A.RailwaysAct1989.index, IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"industrial-relations-code-2020", "2", "(zr)"⟩, ⟨"apprentices-act-1961", "2", "(aa)"⟩, "clause (aa) of section 2 of the Apprentices Act, 1961"⟩,
  ⟨⟨"industrial-relations-code-2020", "30", "(8)"⟩, ⟨"industrial-relations-code-2020", "30", "(5)(ii)"⟩, "clause (ii) of sub-section (5)"⟩,
  ⟨⟨"industrial-relations-code-2020", "99", "(2)(zo)"⟩, ⟨"industrial-relations-code-2020", "70", "(c)"⟩, "clause (c) of section 70"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndustrialRelationsCode2020
