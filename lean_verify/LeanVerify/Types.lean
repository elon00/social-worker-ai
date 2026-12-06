-- Grounded in social-worker-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def social_worker_aiUnitCostWei : Nat := 1
def social_worker_aiMaxCap : Nat := 10000
def social_worker_aiDecimals : Nat := 9
inductive SocialWorkerAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
