-- Grounded in compute-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compute_lensUnitCostWei : Nat := 100000
def compute_lensMaxCap : Nat := 10000
def compute_lensDecimals : Nat := 18
inductive ComputeLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
