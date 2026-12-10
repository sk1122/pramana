import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelhiUrbanAreasTenantSReliefAct1961
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(c)", "(d)", "(d)(i)", "(d)(ii)", "(d)(iii)", "(d)(iv)", "(d)(v)", "(d)(vi)", "(e)", "(f)", "(f)(i)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(2)(a)", "(2)(a)#2", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)"])]


/-- Delhi Urban Areas Tenant S Relief Act, 1961: every section's subdivision paths. Source: India Code the-delhi-urban-areas-tenant-s-relief-act-1961. -/
def index : ActIndex := {
  id := "delhi-urban-areas-tenant-s-relief-act-1961", title := "Delhi Urban Areas Tenant S Relief Act, 1961",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DelhiUrbanAreasTenantSReliefAct1961
