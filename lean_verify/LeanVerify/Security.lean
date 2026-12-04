import LeanVerify.Invariants
namespace LeanVerify
theorem autofx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : autofxMint st amt val = none := by
  simp [autofxMint, hLock]

theorem autofx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * autofxUnitCostWei) : autofxMint st amt val = none := by
  unfold autofxMint
  simp [Nat.not_le_of_lt hUnder]

theorem autofx_zero_owner_rejected (st : ContractState) :
    autofxAcceptOwner st 0 = none := by
  simp [autofxAcceptOwner]
end LeanVerify
