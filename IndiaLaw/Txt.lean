import Lean

/-!
  # Text as a number

  The kernel is slow at decoding `String` literals but has big-number arithmetic built in (`Nat.shiftRight`,
  `Nat.land`, `Nat.shiftLeft`, `+`, `==` run on GMP). So a text here is its UTF-8 bytes read as one natural number,
  **first byte in the lowest eight bits**, together with its length in bytes.

  * `T.has t pos w` : the bytes of `w` stand in `t` at byte offset `pos`. Two shifts and a mask.
  * `T.splice t pos old new` : if `old` stands at `pos`, put `new` in its place. This is how an amendment
    ("for the words X, the words Y shall be substituted") is applied; it fails unless the old words are really there.

  `txt!"…"` turns a string literal into a `T` while the file is being read (elaboration time), so the source shows the
  words of the law and the kernel only ever sees a number. `T.ofString` is the same map as an ordinary function, and
  `txt_agrees` checks the two agree on a sample, so the macro is not trusted blindly.
-/
namespace IndiaLaw.Txt

structure T where
  len : Nat
  val : Nat
  deriving DecidableEq, Repr

/-- The `n` bytes starting at byte `pos`, as a number. -/
@[inline] def T.bytes (t : T) (pos n : Nat) : Nat := (t.val >>> (8 * pos)) &&& ((1 <<< (8 * n)) - 1)

/-- `w` stands in `t` at byte offset `pos`. -/
def T.has (t : T) (pos : Nat) (w : T) : Bool := pos + w.len ≤ t.len && t.bytes pos w.len == w.val

/-- Join two texts. -/
def T.append (a b : T) : T := ⟨a.len + b.len, a.val + (b.val <<< (8 * a.len))⟩

instance : Append T := ⟨T.append⟩

def T.empty : T := ⟨0, 0⟩

/-- The text from byte `pos` on, `n` bytes long. -/
def T.cut (t : T) (pos n : Nat) : T := ⟨n, t.bytes pos n⟩

/-- Replace `old`, which must stand at `pos`, by `new`. `none` if `old` is not there. -/
def T.splice (t : T) (pos : Nat) (old new : T) : Option T :=
  if t.has pos old then
    some ⟨t.len - old.len + new.len,
      (t.val &&& ((1 <<< (8 * pos)) - 1)) + (new.val <<< (8 * pos))
        + ((t.val >>> (8 * (pos + old.len))) <<< (8 * (pos + new.len)))⟩
  else none

/-- Every place where `w` stands in `t`, scanning byte by byte. Only for short texts in proofs; the generator
    computes positions and proofs check them with `has`. -/
def T.occurrences (t : T) (w : T) : List Nat :=
  if w.len = 0 then [] else
  (List.range (t.len + 1 - w.len)).filter fun p => t.has p w

/-- UTF-8 bytes of a string as a `T`, as an ordinary function (used only to check the macro). -/
def utf8 (c : Char) : List Nat :=
  let n := c.toNat
  if n < 0x80 then [n]
  else if n < 0x800 then [0xC0 + n / 64, 0x80 + n % 64]
  else if n < 0x10000 then [0xE0 + n / 4096, 0x80 + (n / 64) % 64, 0x80 + n % 64]
  else [0xF0 + n / 262144, 0x80 + (n / 4096) % 64, 0x80 + (n / 64) % 64, 0x80 + n % 64]

def T.ofString (s : String) : T :=
  let bs := s.toList.flatMap utf8
  ⟨bs.length, bs.foldr (fun b acc => acc * 256 + b) 0⟩

/-- `txt!"words"`: the words as a `T`, computed while the file is read. -/
syntax:max "txt!" str : term

open Lean Elab Term in
elab_rules : term
  | `(txt! $s:str) => do
  let bs := s.getString.toUTF8.toList
  let v := bs.foldr (fun b acc => acc * 256 + b.toNat) 0
  return mkApp2 (mkConst ``T.mk) (mkNatLit bs.length) (mkNatLit v)

/-- The macro and the plain function agree (on ASCII, on a curly quote, on an em dash and on Devanagari). -/
theorem txt_agrees :
    txt!"article 14" = T.ofString "article 14" ∧
    txt!"Equality before law.—The State" = T.ofString "Equality before law.—The State" ∧
    txt!"“armed rebellion”" = T.ofString "“armed rebellion”" ∧
    txt!"भारत" = T.ofString "भारत" := by decide +kernel

/-- A worked example: a substitution is a splice, and it is refused when the old words are not there. -/
example : (txt!"internal disturbance, or").splice 0 txt!"internal disturbance" txt!"armed rebellion"
    = some txt!"armed rebellion, or" := by decide
example : (txt!"internal disturbance, or").splice 1 txt!"internal disturbance" txt!"armed rebellion" = none := by
  decide

end IndiaLaw.Txt
