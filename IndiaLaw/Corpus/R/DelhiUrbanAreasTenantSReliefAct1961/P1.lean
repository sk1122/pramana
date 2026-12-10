import IndiaLaw.Corpus.R.DelhiUrbanAreasTenantSReliefAct1961

namespace IndiaLaw.Corpus.R.DelhiUrbanAreasTenantSReliefAct1961
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"delhi-urban-areas-tenant-s-relief-act-1961", "3", "(2)"⟩, ⟨"delhi-urban-areas-tenant-s-relief-act-1961", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-urban-areas-tenant-s-relief-act-1961", "3", "(2)(c)"⟩, ⟨"delhi-urban-areas-tenant-s-relief-act-1961", "3", "(2)(d)"⟩, "clause (d) or (e)"⟩,
  ⟨⟨"delhi-urban-areas-tenant-s-relief-act-1961", "3", "(2)(c)"⟩, ⟨"delhi-urban-areas-tenant-s-relief-act-1961", "3", "(2)(e)"⟩, "clause (d) or (e)"⟩,
  ⟨⟨"delhi-urban-areas-tenant-s-relief-act-1961", "4", ""⟩, ⟨"delhi-urban-areas-tenant-s-relief-act-1961", "3", ""⟩, "section 3"⟩,
  ⟨⟨"delhi-urban-areas-tenant-s-relief-act-1961", "5", "(1)"⟩, ⟨"delhi-urban-areas-tenant-s-relief-act-1961", "3", "(2)"⟩, "sub-section (2) of section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DelhiUrbanAreasTenantSReliefAct1961
