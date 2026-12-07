import LeanVerify.State
namespace LeanVerify
def cerberus_trio_authenticatorMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * cerberus_trio_authenticatorUnitCostWei then none
  else if st.totalSupply + amount > cerberus_trio_authenticatorMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def cerberus_trio_authenticatorAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
