import LeanVerify.Invariants
namespace LeanVerify
theorem blobstore_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blobstore_lensMint st amt val = none := by
  simp [blobstore_lensMint, hLock]

theorem blobstore_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blobstore_lensUnitCostWei) : blobstore_lensMint st amt val = none := by
  unfold blobstore_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem blobstore_lens_zero_owner_rejected (st : ContractState) :
    blobstore_lensAcceptOwner st 0 = none := by
  simp [blobstore_lensAcceptOwner]
end LeanVerify
