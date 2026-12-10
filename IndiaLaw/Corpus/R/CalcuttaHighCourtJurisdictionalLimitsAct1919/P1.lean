import IndiaLaw.Corpus.R.CalcuttaHighCourtJurisdictionalLimitsAct1919

namespace IndiaLaw.Corpus.R.CalcuttaHighCourtJurisdictionalLimitsAct1919
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"calcutta-high-court-jurisdictional-limits-act-1919", "2", ""⟩, ⟨"calcutta-high-court-jurisdictional-limits-act-1919", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CalcuttaHighCourtJurisdictionalLimitsAct1919
