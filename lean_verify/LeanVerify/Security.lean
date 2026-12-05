import LeanVerify.Invariants
namespace LeanVerify
theorem inferx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : inferx_lensMint st amt val = none := by
  simp [inferx_lensMint, hLock]

theorem inferx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * inferx_lensUnitCostWei) : inferx_lensMint st amt val = none := by
  unfold inferx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem inferx_lens_zero_owner_rejected (st : ContractState) :
    inferx_lensAcceptOwner st 0 = none := by
  simp [inferx_lensAcceptOwner]
end LeanVerify
