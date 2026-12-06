import LeanVerify.Correctness
namespace LeanVerify
def puncher_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (puncher_runMint puncher_runInit 2 (2 * puncher_runUnitCostWei)).isSome = true := by decide
example : puncher_runMint { puncher_runInit with locked := 2 } 1 puncher_runUnitCostWei = none := by decide
example : puncher_runAcceptOwner puncher_runInit 0 = none := by decide
end LeanVerify
