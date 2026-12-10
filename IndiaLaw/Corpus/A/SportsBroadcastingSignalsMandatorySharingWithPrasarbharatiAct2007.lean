import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SportsBroadcastingSignalsMandatorySharingWithPrasarbharatiAct2007
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(d)(i)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(i)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(1)(p)", "(1)(q)", "(1)(r)", "(1)(s)", "(1)(t)", "(1)(u)", "(2)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(2)"])]


/-- Sports Broadcasting Signals Mandatory Sharing With Prasarbharati Act, 2007: every section's subdivision paths. Source: India Code the-sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007. -/
def index : ActIndex := {
  id := "sports-broadcasting-signals-mandatory-sharing-with-prasarbharati-act-2007", title := "Sports Broadcasting Signals Mandatory Sharing With Prasarbharati Act, 2007",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SportsBroadcastingSignalsMandatorySharingWithPrasarbharatiAct2007
