import LeanVerify.Security
namespace LeanVerify
theorem cerberus_trio_authenticator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : cerberus_trio_authenticatorMint st amt val = some st') :
    st'.totalSupply <= cerberus_trio_authenticatorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold cerberus_trio_authenticatorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem cerberus_trio_authenticator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : cerberus_trio_authenticatorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold cerberus_trio_authenticatorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
