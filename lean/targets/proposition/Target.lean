import Mathlib

-- The stack is read from top to bottom. Any new occurrence must start at x.
private def zhaoBlocksPush (x : ℕ) (stack : List ℕ) : Bool :=
  (stack.zip (stack.drop 1)).any fun (b, c) =>
    decide ((c < x ∧ x < b) ∨ (c < b ∧ b < x))

-- Return the updated stack and the entries emitted while processing this input.
private def zhaoPush (x : ℕ) : List ℕ → List ℕ × List ℕ
  | [] => ([x], [])
  | y :: ys =>
      if zhaoBlocksPush x (y :: ys) then
        let (nextStack, popped) := zhaoPush x ys
        (nextStack, y :: popped)
      else
        (x :: y :: ys, [])

private def zhaoStackSort : List ℕ → List ℕ → List ℕ
  | [], stack => stack
  | x :: rest, stack =>
      let (nextStack, popped) := zhaoPush x stack
      popped ++ zhaoStackSort rest nextStack

private def zhaoContainsClassical231 (output : List ℕ) : Bool :=
  output.tails.any fun
    | [] => false
    | a :: afterA =>
        afterA.tails.any fun
          | [] => false
          | b :: afterB => decide (a < b) && afterB.any (fun c => decide (c < a))

/-- Zhao's Table 4 Catalan conjecture for the patterns 2-31 and 3-21. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    ((Finset.univ : Finset (Equiv.Perm (Fin n))).filter (fun π =>
      zhaoContainsClassical231 (zhaoStackSort (List.ofFn (fun i : Fin n => (π i).val)) []) =
        false)).card = catalan n
