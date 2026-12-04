import LeanVerify.Invariants
namespace LeanVerify
theorem drum_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : drumMint st amt val = none := by
  simp [drumMint, hLock]

theorem drum_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * drumUnitCostWei) : drumMint st amt val = none := by
  unfold drumMint
  simp [Nat.not_le_of_lt hUnder]

theorem drum_zero_owner_rejected (st : ContractState) :
    drumAcceptOwner st 0 = none := by
  simp [drumAcceptOwner]
end LeanVerify
