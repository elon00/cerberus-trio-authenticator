-- Grounded in cerberus-trio-authenticator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cerberus_trio_authenticatorUnitCostWei : Nat := 100000
def cerberus_trio_authenticatorMaxCap : Nat := 10000
def cerberus_trio_authenticatorDecimals : Nat := 18
inductive CerberusTrioAuthenticatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
