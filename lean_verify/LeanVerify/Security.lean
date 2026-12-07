import LeanVerify.Invariants
namespace LeanVerify
theorem cerberus_trio_authenticator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cerberus_trio_authenticatorMint st amt val = none := by
  simp [cerberus_trio_authenticatorMint, hLock]

theorem cerberus_trio_authenticator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cerberus_trio_authenticatorUnitCostWei) : cerberus_trio_authenticatorMint st amt val = none := by
  unfold cerberus_trio_authenticatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem cerberus_trio_authenticator_zero_owner_rejected (st : ContractState) :
    cerberus_trio_authenticatorAcceptOwner st 0 = none := by
  simp [cerberus_trio_authenticatorAcceptOwner]
end LeanVerify
