import IndiaLaw.Constitution.Bills

/-!
  # Twenty-nine days in every thirty: the 130th Amendment Bill

  The Constitution (One Hundred and Thirtieth Amendment) Bill, 2025 adds article 75(5A), 164(4A) and a clause to
  239AA: a Minister "who for any period of thirty consecutive days during holding the office as such, is arrested and
  detained in custody" on allegation of an offence punishable with five years or more "shall be removed … by the
  thirty-first day", and "nothing in this clause shall prevent such … Minister from being subsequently appointed …
  on his release from custody".

  The rule is about a run of thirty days. Here a day is a number and `c d = true` means in custody on day `d`.
  Proved:
  * the Bill's words, in all three articles as the Bill would make them (`IndiaLaw.Constitution.Bills`);
  * in custody on every day but one in thirty, a Minister is never removed, over a whole five-year term of 1,826
    days, while in custody on 1,766 of them;
  * and that is the most: any custody pattern with no run of thirty days, over any term, leaves at most 29 days in
    custody in every 30 (so at most 1,766 in 1,826 days). No schedule does better without triggering the clause.
  * Even a run of thirty days only removes: the "Provided also" proviso lets the same person be appointed again on
    release, so removal is no bar to returning.
-/
namespace IndiaLaw.Cases.Custody
open IndiaLaw.Txt IndiaLaw.Constitution.Bills

/-! The Bill's words, in each article it changes. -/
theorem words_75 : after130_75.has 1489 txt!"for any period of thirty consecutive days during holding the office as such, is arrested and detained in custody" = true := by decide +kernel
theorem words_164 : after130_164.has 2578 txt!"for any period of thirty consecutive days during holding the office as such, is arrested and detained in custody" = true := by decide +kernel
theorem words_239AA : after130_239AA.has 4938 txt!"for any period of thirty consecutive days during holding the office as such, is arrested and detained in custody" = true := by decide +kernel
theorem reappoint_75 : after130_75.has 2711 txt!"Provided also that nothing in this clause shall prevent such" = true := by decide +kernel
theorem day31_75 : after130_75.has 1875 txt!"by the thirty-first day" = true := by decide +kernel

/-- Days in custody among days `a, a+1, …, a+n-1`. -/
def cnt (c : Nat → Bool) (a : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => cnt c a n + (if c (a + n) then 1 else 0)

/-- A run of thirty days in custody starting on day `s`: the clause applies. -/
def run30 (c : Nat → Bool) (s : Nat) : Prop := ∀ i, i < 30 → c (s + i) = true

/-- The clause is triggered within the first `n` days. -/
def removedWithin (c : Nat → Bool) (n : Nat) : Bool :=
  (List.range (n + 1 - 30)).any fun s => (List.range 30).all fun i => c (s + i)

/-- In custody on every day except one in thirty. -/
def everyButOne (d : Nat) : Bool := d % 30 != 29

theorem never_removed : removedWithin everyButOne 1826 = false := by decide +kernel
theorem in_custody_1766 : cnt everyButOne 0 1826 = 1766 := by decide +kernel

theorem cnt_le (c : Nat → Bool) (a : Nat) : ∀ n, cnt c a n ≤ n
  | 0 => by simp [cnt]
  | n + 1 => by
    have := cnt_le c a n
    simp only [cnt]; split <;> omega

/-- A stretch with a day out of custody has at least one day fewer in custody. -/
theorem cnt_gap (c : Nat → Bool) (a : Nat) : ∀ n i, i < n → c (a + i) = false → cnt c a n + 1 ≤ n
  | 0, i, h, _ => absurd h (Nat.not_lt_zero i)
  | n + 1, i, h, hf => by
    simp only [cnt]
    by_cases hi : i = n
    · subst hi; simp [hf]; exact cnt_le c a i
    · have := cnt_gap c a n i (by omega) hf
      split <;> omega

theorem cnt_split (c : Nat → Bool) (a m : Nat) : ∀ n, cnt c a (m + n) = cnt c a m + cnt c (a + m) n
  | 0 => by simp [cnt]
  | n + 1 => by
    rw [← Nat.add_assoc]; simp only [cnt]
    rw [cnt_split c a m n, Nat.add_assoc a m n]; omega

/-- Thirty days with no run of thirty: at most twenty-nine in custody. -/
theorem block (c : Nat → Bool) (a : Nat) (h : ¬ run30 c a) : cnt c a 30 ≤ 29 := by
  have : ∃ i, i < 30 ∧ c (a + i) = false := by
    apply Classical.byContradiction; intro hn; apply h; intro i hi
    cases hc : c (a + i) with
    | false => exact absurd ⟨i, hi, hc⟩ hn
    | true => rfl
  obtain ⟨i, hi, hf⟩ := this
  have := cnt_gap c a 30 i hi hf
  omega

/-- No run of thirty days anywhere in the first `30 k` days: at most `29 k` of them in custody. -/
theorem most (c : Nat → Bool) : ∀ k, (∀ s, s + 30 ≤ 30 * k → ¬ run30 c s) → cnt c 0 (30 * k) ≤ 29 * k
  | 0, _ => by simp [cnt]
  | k + 1, h => by
    have e : 30 * (k + 1) = 30 * k + 30 := by omega
    rw [e, cnt_split, Nat.zero_add]
    have h1 := most c k (fun s hs => h s (by omega))
    have h2 := block c (30 * k) (h (30 * k) (by omega))
    omega

/-- Over a five-year term of 1,826 days, a Minister never removed under the clause spends at most 1,766 days in
    custody, and `everyButOne` shows 1,766 is reached. -/
theorem most_in_a_term (c : Nat → Bool) (h : ∀ s, s + 30 ≤ 1826 → ¬ run30 c s) : cnt c 0 1826 ≤ 1766 := by
  have e : (1826 : Nat) = 30 * 60 + 26 := by omega
  rw [e, cnt_split, Nat.zero_add]
  have h1 := most c 60 (fun s hs => h s (by omega))
  have h2 := cnt_le c (30 * 60) 26
  omega

end IndiaLaw.Cases.Custody
