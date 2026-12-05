import LeanVerify.Correctness
namespace LeanVerify
def stakrInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stakrMint stakrInit 2 (2 * stakrUnitCostWei)).isSome = true := by decide
example : stakrMint { stakrInit with locked := 2 } 1 stakrUnitCostWei = none := by decide
example : stakrAcceptOwner stakrInit 0 = none := by decide
end LeanVerify
