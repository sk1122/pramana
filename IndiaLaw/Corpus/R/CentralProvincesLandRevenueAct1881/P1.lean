import IndiaLaw.Corpus.R.CentralProvincesLandRevenueAct1881

namespace IndiaLaw.Corpus.R.CentralProvincesLandRevenueAct1881
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"central-provinces-land-revenue-act-1881", "59", "(b)"⟩, ⟨"central-provinces-land-revenue-act-1881", "59", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "94", "(g)"⟩, ⟨"central-provinces-land-revenue-act-1881", "94", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "94", "(g)"⟩, ⟨"central-provinces-land-revenue-act-1881", "94", "(d)"⟩, "clauses (d), (e), (f) and (g)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "94", "(g)"⟩, ⟨"central-provinces-land-revenue-act-1881", "94", "(e)"⟩, "clauses (d), (e), (f) and (g)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "94", "(g)"⟩, ⟨"central-provinces-land-revenue-act-1881", "94", "(f)"⟩, "clauses (d), (e), (f) and (g)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "94", "(g)"⟩, ⟨"central-provinces-land-revenue-act-1881", "94", "(g)"⟩, "clauses (d), (e), (f) and (g)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "94", "(g)"⟩, ⟨"central-provinces-land-revenue-act-1881", "94", "(b)"⟩, "clauses (a), (b) and (g)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "113", "(b)"⟩, ⟨"central-provinces-land-revenue-act-1881", "113", "(a)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "113", "(b)"⟩, ⟨"central-provinces-land-revenue-act-1881", "113", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "141", "(h)"⟩, ⟨"central-provinces-land-revenue-act-1881", "141", "(e)"⟩, "clause (e)"⟩,
  ⟨⟨"central-provinces-land-revenue-act-1881", "162", ""⟩, ⟨"central-provinces-land-revenue-act-1881", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CentralProvincesLandRevenueAct1881
