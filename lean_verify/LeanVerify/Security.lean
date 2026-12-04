import LeanVerify.Invariants
namespace LeanVerify
theorem basex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : basexMint st amt val = none := by
  simp [basexMint, hLock]

theorem basex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * basexUnitCostWei) : basexMint st amt val = none := by
  unfold basexMint
  simp [Nat.not_le_of_lt hUnder]

theorem basex_zero_owner_rejected (st : ContractState) :
    basexAcceptOwner st 0 = none := by
  simp [basexAcceptOwner]
end LeanVerify
