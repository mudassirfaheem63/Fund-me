# Assignment 03: Fund Me (OpenZeppelin version)

Log ETH contribute karte hain, har address ki contribution record hoti
hai, aur sirf owner saara fund withdraw kar sakta hai.

OpenZeppelin se do cheezein li gayi hain:

```text
Ownable          owner() aur onlyOwner tala
ReentrancyGuard  withdraw par nonReentrant hifazat
```

## Files

```text
src/FundMe.sol            Ownable + ReentrancyGuard
script/DeployFundMe.s.sol deploy + 0.001 ETH fund
test/FundMe.t.sol         9 test
lib/                      OpenZeppelin + forge-std andar bundled
```

**`forge install` bilkul nahi chalana.** Libraries zip ke andar pehle se hain.

## Pehle test chalao

```bash
cd 03-fund-me-oz
forge test -vv
```

Expected: **9 passed; 0 failed**

## Sepolia deploy

`.env.example` ki copy bana kar `.env` banao aur sirf `PRIVATE_KEY`
apni wali daalo. Private key kabhi chat ya GitHub par mat bhejna.

```bash
set -a; source .env; set +a
echo "$SEPOLIA_RPC_URL"
forge script script/DeployFundMe.s.sol --rpc-url "$SEPOLIA_RPC_URL" --broadcast --slow
```

Script do transaction bhejegi:

```text
1. FundMe deploy     owner tum hoge
2. fund 0.001 ETH    pehli contribution tumhari
```

Output mein `FUNDME_ADDRESS=` aur `OWNER=` print honge. Woh dono line
`.env` mein paste kar do.
