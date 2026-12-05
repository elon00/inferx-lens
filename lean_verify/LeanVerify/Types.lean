-- Grounded in inferx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def inferx_lensUnitCostWei : Nat := 100000
def inferx_lensMaxCap : Nat := 10000
def inferx_lensDecimals : Nat := 18
inductive InferxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
