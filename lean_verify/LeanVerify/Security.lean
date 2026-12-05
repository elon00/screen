import LeanVerify.Invariants
namespace LeanVerify
theorem screen_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : screenMint st amt val = none := by
  simp [screenMint, hLock]

theorem screen_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * screenUnitCostWei) : screenMint st amt val = none := by
  unfold screenMint
  simp [Nat.not_le_of_lt hUnder]

theorem screen_zero_owner_rejected (st : ContractState) :
    screenAcceptOwner st 0 = none := by
  simp [screenAcceptOwner]
end LeanVerify
