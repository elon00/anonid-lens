import LeanVerify.Invariants
namespace LeanVerify
theorem anonid_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anonid_lensMint st amt val = none := by
  simp [anonid_lensMint, hLock]

theorem anonid_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anonid_lensUnitCostWei) : anonid_lensMint st amt val = none := by
  unfold anonid_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem anonid_lens_zero_owner_rejected (st : ContractState) :
    anonid_lensAcceptOwner st 0 = none := by
  simp [anonid_lensAcceptOwner]
end LeanVerify
