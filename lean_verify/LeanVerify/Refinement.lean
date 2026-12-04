import LeanVerify.Correctness
namespace LeanVerify
def decryptxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (decryptxMint decryptxInit 2 (2 * decryptxUnitCostWei)).isSome = true := by decide
example : decryptxMint { decryptxInit with locked := 2 } 1 decryptxUnitCostWei = none := by decide
example : decryptxAcceptOwner decryptxInit 0 = none := by decide
end LeanVerify
