import LeanVerify.Correctness
namespace LeanVerify
def martin_luther_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (martin_luther_aiMint martin_luther_aiInit 2 (2 * martin_luther_aiUnitCostWei)).isSome = true := by decide
example : martin_luther_aiMint { martin_luther_aiInit with locked := 2 } 1 martin_luther_aiUnitCostWei = none := by decide
example : martin_luther_aiAcceptOwner martin_luther_aiInit 0 = none := by decide
end LeanVerify
