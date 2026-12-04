import LeanVerify.Correctness
namespace LeanVerify
def drumInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (drumMint drumInit 2 (2 * drumUnitCostWei)).isSome = true := by decide
example : drumMint { drumInit with locked := 2 } 1 drumUnitCostWei = none := by decide
example : drumAcceptOwner drumInit 0 = none := by decide
end LeanVerify
