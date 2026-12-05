import LeanVerify.Correctness
namespace LeanVerify
def blobstore_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blobstore_lensMint blobstore_lensInit 2 (2 * blobstore_lensUnitCostWei)).isSome = true := by decide
example : blobstore_lensMint { blobstore_lensInit with locked := 2 } 1 blobstore_lensUnitCostWei = none := by decide
example : blobstore_lensAcceptOwner blobstore_lensInit 0 = none := by decide
end LeanVerify
