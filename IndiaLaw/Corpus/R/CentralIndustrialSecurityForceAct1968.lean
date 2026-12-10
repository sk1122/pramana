import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralIndustrialSecurityForceAct1968
import IndiaLaw.Corpus.A.IndianPartnershipAct1932

namespace IndiaLaw.Corpus.R.CentralIndustrialSecurityForceAct1968
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralIndustrialSecurityForceAct1968.index, IndiaLaw.Corpus.A.IndianPartnershipAct1932.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-industrial-security-force-act-1968", "15A", "(1)(a)"⟩, ⟨"central-industrial-security-force-act-1968", "15A", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"central-industrial-security-force-act-1968", "22", "(3)"⟩, ⟨"central-industrial-security-force-act-1968", "22", "(7)"⟩, "clause 7"⟩,
  ⟨⟨"central-industrial-security-force-act-1968", "22", "(3)"⟩, ⟨"central-industrial-security-force-act-1968", "22", "(14)"⟩, "clause 14"⟩,
  ⟨⟨"central-industrial-security-force-act-1968", "22", "(3)"⟩, ⟨"central-industrial-security-force-act-1968", "22", "(10)"⟩, "clause 10"⟩,
  ⟨⟨"central-industrial-security-force-act-1968", "22", "(3)"⟩, ⟨"central-industrial-security-force-act-1968", "22", "(11)"⟩, "clauses 11, 12 and 13"⟩,
  ⟨⟨"central-industrial-security-force-act-1968", "22", "(3)"⟩, ⟨"central-industrial-security-force-act-1968", "22", "(12)"⟩, "clauses 11, 12 and 13"⟩,
  ⟨⟨"central-industrial-security-force-act-1968", "22", "(3)"⟩, ⟨"central-industrial-security-force-act-1968", "22", "(13)"⟩, "clauses 11, 12 and 13"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CentralIndustrialSecurityForceAct1968
