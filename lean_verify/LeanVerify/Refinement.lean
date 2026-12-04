import LeanVerify.Correctness
namespace LeanVerify
def maximaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (maximaMint maximaInit 2 (2 * maximaUnitCostWei)).isSome = true := by decide
example : maximaMint { maximaInit with locked := 2 } 1 maximaUnitCostWei = none := by decide
example : maximaAcceptOwner maximaInit 0 = none := by decide
end LeanVerify
