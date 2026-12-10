import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HighCourtAtPatnaEstablishmentOfAPermanentBenchAtRanchiAct1976
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""])]


/-- High Court At Patna Establishment of A Permanent Bench At Ranchi Act, 1976: every section's subdivision paths. Source: India Code the-high-court-at-patna-establishment-of-a-permanent-bench-at-ranchi-act-1976. -/
def index : ActIndex := {
  id := "high-court-at-patna-establishment-of-a-permanent-bench-at-ranchi-act-1976", title := "High Court At Patna Establishment of A Permanent Bench At Ranchi Act, 1976",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HighCourtAtPatnaEstablishmentOfAPermanentBenchAtRanchiAct1976
