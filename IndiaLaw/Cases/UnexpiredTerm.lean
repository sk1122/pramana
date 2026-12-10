import IndiaLaw.Constitution.Bills

/-!
  # One early dissolution, and no House gets five years again: the 129th Amendment Bill

  The Constitution (One Hundred and Twenty-ninth Amendment) Bill, 2024 rewrites article 83 (and, alike, 172):
  (3) the five years from a House's first meeting are its "full term"; (4) a House "dissolved sooner than the expiry
  of its full term" has as its "unexpired term" the time from its dissolution to five years from its first meeting;
  (5) the House elected after such a dissolution "shall continue for such period as is equal to the unexpired term of
  the immediately preceding House … and expiration of this period shall operate as a dissolution of the House".

  Read literally, that expiry is a dissolution before five years from the new House's own first meeting, so (4)
  applies to it in turn. With terms measured in days (five years = 1,826), if a House is dissolved early leaving
  `u` days unexpired (0 < u < 1,826), the Houses that follow live `u`, `1826 - u`, `u`, `1826 - u`, …: every pair
  adds up to one five-year term, and none of them ever lives five years. Proved below, with the Bill's words.

  This is the text's literal reading, from the Bill as introduced; whether a court would read clause (4) as reaching
  a House whose life clause (5) has already cut short is a question of interpretation the proof does not settle.
-/
namespace IndiaLaw.Cases.UnexpiredTerm
open IndiaLaw.Txt IndiaLaw.Constitution.Bills

theorem full_term : after129_83.has 824 txt!"The five-year period from the date of first meeting of the House of the People shall be referred to as the full term of the House of the People" = true := by decide +kernel
theorem unexpired : after129_83.has 973 txt!"Where the House of the People is dissolved sooner than the expiry of its full term, the period between its date of dissolution and five years from the date of the first meeting shall be referred to as its unexpired term" = true := by decide +kernel
theorem new_house : after129_83.has 1441 txt!"shall continue for such period as is equal to the unexpired term of the immediately preceding House of the People and expiration of this period shall operate as a dissolution of the House" = true := by decide +kernel

/-- Five years, in days. -/
def full : Nat := 1826

/-- A House that lives `l` days, ended before its full term: the unexpired term it leaves (clause 4). -/
def unexpiredOf (l : Nat) : Nat := full - l

/-- The lives of the Houses after an early dissolution that left `u` days: the first lives `u` (clause 5), and each
    later one lives what its predecessor left unexpired. -/
def life (u : Nat) : Nat → Nat
  | 0 => u
  | n + 1 => unexpiredOf (life u n)

theorem life_alternates (u : Nat) (h : u ≤ full) : ∀ n, life u n = if n % 2 = 0 then u else full - u
  | 0 => by simp [life]
  | n + 1 => by
    have ih := life_alternates u h n
    simp only [life, unexpiredOf, ih, full] at *
    split <;> split <;> omega

/-- No House after the early dissolution ever lives five years. -/
theorem never_full (u : Nat) (h0 : 0 < u) (h1 : u < full) (n : Nat) : life u n < full := by
  rw [life_alternates u (by omega) n]; split <;> simp [full] at * <;> omega

/-- Each two Houses in a row add up to exactly one five-year term. -/
theorem pairs (u : Nat) (h : u ≤ full) (n : Nat) : life u n + life u (n + 1) = full := by
  rw [life_alternates u h n, life_alternates u h (n + 1)]
  have : (n + 1) % 2 = 0 ↔ ¬ n % 2 = 0 := by omega
  split <;> split <;> simp_all [full] <;> omega

/-- An example: dissolved one year (365 days) in, the next Houses live 1,461 and 365 days, alternately. -/
example : (List.range 6).map (life 1461) = [1461, 365, 1461, 365, 1461, 365] := by decide

end IndiaLaw.Cases.UnexpiredTerm
