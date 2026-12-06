import LeanVerify.Correctness
namespace LeanVerify
def cerberus_trio_authenticatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cerberus_trio_authenticatorMint cerberus_trio_authenticatorInit 2 (2 * cerberus_trio_authenticatorUnitCostWei)).isSome = true := by decide
example : cerberus_trio_authenticatorMint { cerberus_trio_authenticatorInit with locked := 2 } 1 cerberus_trio_authenticatorUnitCostWei = none := by decide
example : cerberus_trio_authenticatorAcceptOwner cerberus_trio_authenticatorInit 0 = none := by decide
end LeanVerify
