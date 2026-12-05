import LeanVerify.Invariants
namespace LeanVerify
theorem compute_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compute_lensMint st amt val = none := by
  simp [compute_lensMint, hLock]

theorem compute_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compute_lensUnitCostWei) : compute_lensMint st amt val = none := by
  unfold compute_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem compute_lens_zero_owner_rejected (st : ContractState) :
    compute_lensAcceptOwner st 0 = none := by
  simp [compute_lensAcceptOwner]
end LeanVerify
