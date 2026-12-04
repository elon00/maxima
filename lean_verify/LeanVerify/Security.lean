import LeanVerify.Invariants
namespace LeanVerify
theorem maxima_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : maximaMint st amt val = none := by
  simp [maximaMint, hLock]

theorem maxima_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * maximaUnitCostWei) : maximaMint st amt val = none := by
  unfold maximaMint
  simp [Nat.not_le_of_lt hUnder]

theorem maxima_zero_owner_rejected (st : ContractState) :
    maximaAcceptOwner st 0 = none := by
  simp [maximaAcceptOwner]
end LeanVerify
