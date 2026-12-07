import LeanVerify.Invariants
namespace LeanVerify
theorem sitta_nuthatch_sorter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sitta_nuthatch_sorterMint st amt val = none := by
  simp [sitta_nuthatch_sorterMint, hLock]

theorem sitta_nuthatch_sorter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sitta_nuthatch_sorterUnitCostWei) : sitta_nuthatch_sorterMint st amt val = none := by
  unfold sitta_nuthatch_sorterMint
  simp [Nat.not_le_of_lt hUnder]

theorem sitta_nuthatch_sorter_zero_owner_rejected (st : ContractState) :
    sitta_nuthatch_sorterAcceptOwner st 0 = none := by
  simp [sitta_nuthatch_sorterAcceptOwner]
end LeanVerify
