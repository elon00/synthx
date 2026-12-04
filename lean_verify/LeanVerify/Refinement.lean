import LeanVerify.Correctness
namespace LeanVerify
def synthxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (synthxMint synthxInit 2 (2 * synthxUnitCostWei)).isSome = true := by decide
example : synthxMint { synthxInit with locked := 2 } 1 synthxUnitCostWei = none := by decide
example : synthxAcceptOwner synthxInit 0 = none := by decide
end LeanVerify
