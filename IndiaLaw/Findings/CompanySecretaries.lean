/-
  A fault in the law itself, checked against the official texts (hand-written; evidence in
  data/findings/company-secretaries-ss20a-20b.md).

  The Company Secretaries Act, 1980 cites sections 20A and 20B from provisions that are in force, but the section of
  the amending Act that inserts 20A–20D has not been brought into force.

  Sources:
  * The Chartered Accountants, the Cost and Works Accountants and the Company Secretaries (Amendment) Act, 2022
    (12 of 2022), Gazette of India; India Code item 08bef67b-e625-4ab9-ba26-6d059a821aea. Chapter IV (ss.74–104)
    amends the Company Secretaries Act; s.88 inserts Chapter IVA, ss.20A–20D.
  * S.O. 2184(E), 10 May 2022 (egazette.gov.in/WriteReadData/2022/235713.pdf): the provisions of Act 12 of 2022
    brought into force on that day.
  * The Company Secretaries Act, 1980, India Code consolidated text as on 2026-08-12 (item
    74d2f949-09b4-4e0d-b98a-75bfb753223d): s.2(1)(j) "Subs. by Act 12 of 2022, s. 74"; s.39(2)(p)–(pe) "Subs. by Act
    12 of 2022, s. 104"; no sections 20A–20D.

  What is not proved: that no later notification brought s.88 into force. India Code's text of 12 August 2026 still
  has no Chapter IVA, which is consistent with none; the model takes S.O. 2184(E) as the only commencement notice.
-/
import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CompanySecretariesAct1980

namespace IndiaLaw.Findings.CompanySecretaries
open IndiaLaw.Corpus

/-- A provision of Act 12 of 2022 named in S.O. 2184(E): a whole section, or a section with some clauses excepted. -/
inductive Commenced where
  | whole (s : Nat)
  | except (s : Nat) (clauses : List String)
  deriving DecidableEq, Repr

def range (a b : Nat) : List Commenced := (List.range' a (b + 1 - a)).map .whole

/-- The schedule of S.O. 2184(E), entry by entry (Sl. No. 1–17). -/
def so2184 : List Commenced :=
  range 1 15 ++ [.except 16 ["(i)"]] ++ range 17 19 ++ [.whole 24] ++ range 28 35 ++ [.except 36 ["(i)"]] ++
  [.except 37 ["(i)", "(ii)"]] ++ range 38 50 ++ [.except 51 ["(i)"]] ++ range 52 54 ++ [.whole 59] ++
  range 63 71 ++ range 74 83 ++ [.except 84 ["(i)"]] ++ range 85 87 ++ [.whole 92] ++ range 96 104

/-- Section `s` of Act 12 of 2022 is in force, wholly or in part. -/
def inForce (s : Nat) : Bool :=
  so2184.any fun | .whole n => n == s | .except n _ => n == s

/-- Sections of Act 12 of 2022 that insert sections into the Company Secretaries Act. -/
def inserts : List (Nat × List String) := [(88, ["20A", "20B", "20C", "20D"])]

/-- A citation of a section of the Company Secretaries Act, made by words that a section of Act 12 of 2022 put there. -/
structure Citation where
  at_ : String      -- where the words are in the Company Secretaries Act
  by_ : Nat         -- the section of Act 12 of 2022 that substituted them
  cites : String    -- the section of the Company Secretaries Act they cite
  words : String
  deriving Repr

def citations : List Citation := [
  ⟨"2(1)(j)", 74, "20B", "the Register of firms of the Institute maintained under section 20B"⟩,
  ⟨"39(2)(p)", 104, "20A", "the terms and conditions of such registration under section 20A"⟩,
  ⟨"39(2)(pa)", 104, "20B", "the annual list of firms ... shall be published under sub-section (3), of section 20B"⟩]

/-- The section of Act 12 of 2022 that would insert `sec`, if any. -/
def insertedBy (sec : String) : Option Nat := (inserts.find? (·.2.contains sec)).map (·.1)

/-- Every citing provision was put there by a section of Act 12 of 2022 that is in force. -/
theorem citing_words_in_force : citations.all (fun c => inForce c.by_) = true := by decide

/-- Every cited section would be inserted by s.88, and s.88 is not in force. -/
theorem cited_sections_not_in_force :
    citations.all (fun c => insertedBy c.cites == some 88) = true ∧ inForce 88 = false := by decide

/-- The two matching chapters for the other professions are not in force either: s.20 (Chartered Accountants Act,
    Chapter IVA) and s.55 (Cost and Works Accountants Act, Chapter IVA). -/
theorem twin_chapters_not_in_force : (inForce 20, inForce 55) = (false, false) := by decide

/-- The Company Secretaries Act as modelled has none of the cited sections: what is in force matches. -/
theorem cited_sections_absent :
    citations.all (fun c => !IndiaLaw.Corpus.A.CompanySecretariesAct1980.index.has c.cites) = true := by
  decide +kernel

end IndiaLaw.Findings.CompanySecretaries
