-- Grounded in martin-luther-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def martin_luther_aiUnitCostWei : Nat := 1
def martin_luther_aiMaxCap : Nat := 10000
def martin_luther_aiDecimals : Nat := 9
inductive MartinLutherAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
