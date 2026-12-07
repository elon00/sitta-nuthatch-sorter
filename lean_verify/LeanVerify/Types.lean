-- Grounded in sitta-nuthatch-sorter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sitta_nuthatch_sorterUnitCostWei : Nat := 100000
def sitta_nuthatch_sorterMaxCap : Nat := 10000
def sitta_nuthatch_sorterDecimals : Nat := 18
inductive SittaNuthatchSorterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
