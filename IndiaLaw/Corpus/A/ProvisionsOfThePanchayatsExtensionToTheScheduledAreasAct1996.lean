import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ProvisionsOfThePanchayatsExtensionToTheScheduledAreasAct1996
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(e)(ii)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(m)(i)", "(m)(ii)", "(m)(iii)", "(m)(iv)", "(m)(v)", "(m)(vi)", "(m)(vii)", "(n)", "(o)"]),
    ("5", [""])]


/-- Provisions of the Panchayats Extension to the Scheduled Areas Act, 1996: every section's subdivision paths. Source: India Code the-provisions-of-the-panchayats-extension-to-the-scheduled-areas-act-1996. -/
def index : ActIndex := {
  id := "provisions-of-the-panchayats-extension-to-the-scheduled-areas-act-1996", title := "Provisions of the Panchayats Extension to the Scheduled Areas Act, 1996",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ProvisionsOfThePanchayatsExtensionToTheScheduledAreasAct1996
