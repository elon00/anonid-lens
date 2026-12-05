import LeanVerify.Correctness
namespace LeanVerify
def anonid_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anonid_lensMint anonid_lensInit 2 (2 * anonid_lensUnitCostWei)).isSome = true := by decide
example : anonid_lensMint { anonid_lensInit with locked := 2 } 1 anonid_lensUnitCostWei = none := by decide
example : anonid_lensAcceptOwner anonid_lensInit 0 = none := by decide
end LeanVerify
