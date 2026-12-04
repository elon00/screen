import LeanVerify.Correctness
namespace LeanVerify
def screenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (screenMint screenInit 2 (2 * screenUnitCostWei)).isSome = true := by decide
example : screenMint { screenInit with locked := 2 } 1 screenUnitCostWei = none := by decide
example : screenAcceptOwner screenInit 0 = none := by decide
end LeanVerify
