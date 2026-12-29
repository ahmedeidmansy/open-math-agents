import Mathlib

/-!
# Is there a run of eight terms with the same digit product under `n → n + P(n)`?

Source: https://lefttosolve.com/p/is-there-a-run-of-eight-terms-with-the-same-digit-product-un-p-0128
(the question is OEIS A340907, asked by Bernard Schott in January 2021)

Let `P(n)` be the product of the decimal digits of a positive integer `n`, so `P(n) = 0` when `n` has
a zero digit.

Question. Do there exist positive integers `n` and `p` with `P(n + i p) = p` for every `i < 8`?

Conventions:
- The question is stated as the source states it, as an existential question answered by a pair
  `(n, p)`.
- `P` is written as the product of the base-ten digits, `(Nat.digits 10 n).prod`. For a positive `n`
  this is the product of its decimal digits, and it is `0` exactly when one digit is `0`. The digits of
  `0` are the empty list, whose product is `1`; the source only defines `P` on positive integers, and
  `n` is required to be positive here.
- `n` and `p` are natural numbers with `0 < n` and `0 < p`, as the source asks for positive integers.
- The eight terms are `n, n + p, …, n + 7 p`, written `n + i * p` for `i < 8`.

Credit: @ahmedeidmansy
-/

namespace OMA.S_is_there_a_run_of_eight_terms_with_the_same_digit_product_un_p_0128

/-- `P n` is the product of the decimal digits of `n`. -/
def digitProduct (n : ℕ) : ℕ := (Nat.digits 10 n).prod

/-- There are positive integers `n` and `p` with `P (n + i * p) = p` for every `i < 8`. -/
theorem main : ∃ n p : ℕ, 0 < n ∧ 0 < p ∧ ∀ i < 8, digitProduct (n + i * p) = p := by sorry

end OMA.S_is_there_a_run_of_eight_terms_with_the_same_digit_product_un_p_0128
