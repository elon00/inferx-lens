import LeanVerify.Correctness
namespace LeanVerify
def inferx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (inferx_lensMint inferx_lensInit 2 (2 * inferx_lensUnitCostWei)).isSome = true := by decide
example : inferx_lensMint { inferx_lensInit with locked := 2 } 1 inferx_lensUnitCostWei = none := by decide
example : inferx_lensAcceptOwner inferx_lensInit 0 = none := by decide
end LeanVerify
