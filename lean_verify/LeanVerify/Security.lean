import LeanVerify.Invariants
namespace LeanVerify
theorem patikadev999_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : patikadev999Mint st amt val = none := by
  simp [patikadev999Mint, hLock]

theorem patikadev999_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * patikadev999UnitCostWei) : patikadev999Mint st amt val = none := by
  unfold patikadev999Mint
  simp [Nat.not_le_of_lt hUnder]

theorem patikadev999_zero_owner_rejected (st : ContractState) :
    patikadev999AcceptOwner st 0 = none := by
  simp [patikadev999AcceptOwner]
end LeanVerify
