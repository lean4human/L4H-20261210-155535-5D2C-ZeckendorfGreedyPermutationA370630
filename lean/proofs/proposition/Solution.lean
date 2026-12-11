-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.Combinatorics.Permutation.ZeckendorfGreedyPermutation

open D5.S3.Combinatorics.Permutation.ZeckendorfGreedyPermutation in
theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  refine ⟨a, ?_⟩
  simpa only [a370630IsGreedyPermutation, a370630Eligible, a370630Adjacent,
    a370630Support, IsGreedyPermutation, Eligible, Adjacent, support,
    D5.S0.Conventions.wdigits] using result
