import LeanVerify.Correctness
namespace LeanVerify
def tipper_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tipper_runMint tipper_runInit 2 (2 * tipper_runUnitCostWei)).isSome = true := by decide
example : tipper_runMint { tipper_runInit with locked := 2 } 1 tipper_runUnitCostWei = none := by decide
example : tipper_runAcceptOwner tipper_runInit 0 = none := by decide
end LeanVerify
