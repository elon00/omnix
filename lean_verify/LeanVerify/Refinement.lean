import LeanVerify.Correctness
namespace LeanVerify
def omnixInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (omnixMint omnixInit 2 (2 * omnixUnitCostWei)).isSome = true := by decide
example : omnixMint { omnixInit with locked := 2 } 1 omnixUnitCostWei = none := by decide
example : omnixAcceptOwner omnixInit 0 = none := by decide
end LeanVerify
