import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PublicRecordsAct1993
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(e)(ii)", "(e)(iii)", "(f)", "(f)(i)", "(f)(ii)", "(f)(iii)", "(f)(iv)", "(g)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(2)(r)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(2)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("14", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)"]),
    ("18", [""])]


/-- Public Records Act, 1993: every section's subdivision paths. Source: India Code the-public-records-act-1993. -/
def index : ActIndex := {
  id := "public-records-act-1993", title := "Public Records Act, 1993",
  sections := s1}

theorem section_count : index.sections.length = 18 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PublicRecordsAct1993
