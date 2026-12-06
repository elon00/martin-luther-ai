import LeanVerify.Invariants
namespace LeanVerify
theorem martin_luther_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : martin_luther_aiMint st amt val = none := by
  simp [martin_luther_aiMint, hLock]

theorem martin_luther_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * martin_luther_aiUnitCostWei) : martin_luther_aiMint st amt val = none := by
  unfold martin_luther_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem martin_luther_ai_zero_owner_rejected (st : ContractState) :
    martin_luther_aiAcceptOwner st 0 = none := by
  simp [martin_luther_aiAcceptOwner]
end LeanVerify
