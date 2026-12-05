import LeanVerify.Correctness
namespace LeanVerify
def compute_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compute_lensMint compute_lensInit 2 (2 * compute_lensUnitCostWei)).isSome = true := by decide
example : compute_lensMint { compute_lensInit with locked := 2 } 1 compute_lensUnitCostWei = none := by decide
example : compute_lensAcceptOwner compute_lensInit 0 = none := by decide
end LeanVerify
