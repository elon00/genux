import LeanVerify.Correctness
namespace LeanVerify
def genuxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (genuxMint genuxInit 2 (2 * genuxUnitCostWei)).isSome = true := by decide
example : genuxMint { genuxInit with locked := 2 } 1 genuxUnitCostWei = none := by decide
example : genuxAcceptOwner genuxInit 0 = none := by decide
end LeanVerify
