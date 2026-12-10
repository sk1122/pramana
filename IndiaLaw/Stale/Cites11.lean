import IndiaLaw.Stale.Concordance

/-! Citations of the repealed codes in central Acts, part 11: water-prevention-and-control-of-pollution-act-1974 s.49 to works-of-defence-act-1903 s.11.
Source: the official India Code text of each Act (build/corpus-official). -/

namespace IndiaLaw.Stale.Cites11
open IndiaLaw IndiaLaw.Stale

def cites : List OldCite := [
  ⟨"water-prevention-and-control-of-pollution-act-1974", "49", { code := "crpc", sec := "29", path := "" }⟩,
  ⟨"water-prevention-and-control-of-pollution-act-1974", "50", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"wealth-tax-act-1957", "2", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"wealth-tax-act-1957", "22L", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"wealth-tax-act-1957", "22L", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"wealth-tax-act-1957", "22L", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"wealth-tax-act-1957", "35M", { code := "crpc", sec := "360", path := "" }⟩,
  ⟨"wealth-tax-act-1957", "37", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"wealth-tax-act-1957", "37", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"wealth-tax-act-1957", "37", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"wealth-tax-act-1957", "38", { code := "iea", sec := "126", path := "" }⟩,
  ⟨"whistle-blowers-protection-act-2011", "7", { code := "crpc", sec := "195", path := "" }⟩,
  ⟨"whistle-blowers-protection-act-2011", "7", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"whistle-blowers-protection-act-2011", "7", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"whistle-blowers-protection-act-2011", "7", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"works-of-defence-act-1903", "11", { code := "ipc", sec := "175", path := "" }⟩,
  ⟨"works-of-defence-act-1903", "11", { code := "ipc", sec := "176", path := "" }⟩]

/-- Citations whose cited section has no successor read yet (no row in the concordance, no clear text match):
not counted as live or dead. -/
def unread : List OldCite := [
]

/-- Each cited section existed in its code. -/
theorem known : cites.all (fun c => oldIndex.has c.old) = true := by decide +kernel

/-- Each citation is live (its successor exists in the new code) or dead (no successor). -/
theorem classified : cites.all (fun c => c.live IndiaLaw.index concordance || c.dead concordance) = true := by
  decide +kernel

/-- The dead citations in this part: (Act, section, code, cited section). -/
theorem dead : (cites.filter (OldCite.dead concordance)).map (fun c => (c.src, c.srcSec, c.old.code, c.old.sec)) =
    [] := by decide +kernel

theorem live_count : (cites.filter (OldCite.live IndiaLaw.index concordance)).length = 17 := by
  decide +kernel

/-- The unread citations are indeed neither live nor dead under the concordance. -/
theorem unread_open : unread.all (fun c => !(c.live IndiaLaw.index concordance || c.dead concordance)) = true := by
  decide +kernel

end IndiaLaw.Stale.Cites11
