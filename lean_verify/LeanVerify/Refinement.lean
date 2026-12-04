import LeanVerify.Correctness
namespace LeanVerify
def autofxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (autofxMint autofxInit 2 (2 * autofxUnitCostWei)).isSome = true := by decide
example : autofxMint { autofxInit with locked := 2 } 1 autofxUnitCostWei = none := by decide
example : autofxAcceptOwner autofxInit 0 = none := by decide
end LeanVerify
