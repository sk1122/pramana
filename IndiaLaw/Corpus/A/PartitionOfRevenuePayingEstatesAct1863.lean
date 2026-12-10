import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PartitionOfRevenuePayingEstatesAct1863
open IndiaLaw.Corpus


/-- Partition of Revenue Paying Estates Act, 1863: every section's subdivision paths. Source: India Code the-partition-of-revenue-paying-estates-act-1863. -/
def index : ActIndex := {
  id := "partition-of-revenue-paying-estates-act-1863", title := "Partition of Revenue Paying Estates Act, 1863",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PartitionOfRevenuePayingEstatesAct1863
