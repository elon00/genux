import LeanVerify.Invariants
namespace LeanVerify
theorem genux_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : genuxMint st amt val = none := by
  simp [genuxMint, hLock]

theorem genux_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * genuxUnitCostWei) : genuxMint st amt val = none := by
  unfold genuxMint
  simp [Nat.not_le_of_lt hUnder]

theorem genux_zero_owner_rejected (st : ContractState) :
    genuxAcceptOwner st 0 = none := by
  simp [genuxAcceptOwner]
end LeanVerify
