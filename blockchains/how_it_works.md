## How Blockchains Work - End to End

1. The problem blockchains solve
Before blockchains, transferring value digitally required a trusted middleman (a bank, PayPal, Visa). They maintain a ledger - a record of who owns what. The problem:

* You have to trust them not to cheat, get hacked, or freeze your funds
* They're a singl point of failure
* They can censor transactions
* They charge fees for being the middleman

A blockchain is a ledger that no single entity controls, where participants collectively agree on what's true without trusting each other.

2. What a Blockchain Actually Is
At its core: an append-only database replicated across thousands of computers, where everyone agrees on the contents without a central authority.
Break that down:

* Append-only: You can only add data, never edit or delete past entries
* Replicated: Every participant (node) has a full copy
* Agreement without authority: Consensus mechanisms replace the middleman

3. Cryptographic Primitives (The Building Blocks)

* Hash Functions
A hash function takes any input and produces a fixed size output (a "digest") Ethereum uses Keccak-256

Input: "Hello"        → 0x1c8aff950685c2ed4bc3174f3472287b56d9517b9c948127319a09a7a36deac8
Input: "Hello."       → 0xa0703fd14d1e82f0e98bfb4883f597da6e1c28f42e60b3b2bfc79a76b6756a17
Input: (entire Bible) → (still 256 bits)


Properties that matter:
- Deterministic: Same input always gives same output
- Avalanche effect: Change one bit of input, output changes completely
- One-way: You can't reverse a hash back to its input
- Collision resistant: Practically impossible to find two inputs with the same hash

Why this Matters: Hashes are how blocks reference each other, how transactions are verified, and how data integrity is guaranteed

* Public-Key Cryptography

Every user has a key pair:
Private Key (secret):  0x4c0883a69102937d623... (random 256-bit number)
        ↓ (elliptic curve multiplication — one-way)
Public Key:            0x04bfcab4a29c1a3e50... (derived, can be shared)
        ↓ (Keccak-256 hash, take last 20 bytes)
Address:               0x742d35Cc6634C0532925a3b844Bc9e7595f2bD18

- Prive key: Only i know this. It signs transactions. Lose it = lose everything
- Public key: Derived from private key. Used to verify signatures
- Address: derived from public key. This is my identity on-chain

The math (elliptic curve cryptography) makes it so:
- Private -> Public: easy (one multiplication)
- Public -> Private: Impossible (would take billions of years)

* Digital Signatures

When i send a transaction, i sign it with my private key:
Transaction: "Send 1 Eth from 0x742d... to 0xABC..."
     + Private Key
     -> Signature (r, s, v values)
Anyone can take the signature + transaction + public key and mathematically verify:

- This transaction was created by the owner of that private key
- The transaction hasn't been tampered with

No one can forge my signature without the private key

4. Transactions
A transaction is a signed instruction from one account to the network. On Ethereum:
```rs
Transaction {
    nonce:      7,              // sender's tx count (prevents replay)
    to:         0xABC...,       // recipient address (or null for contract creation)
    value:      1000000000000000000,  // amount in wei (1 ETH)
    data:       0x...,          // empty for simple transfers, contains code for contract calls
    gasLimit:   21000,          // max gas units you'll pay for
    maxFeePerGas:     30 gwei,  // max price per gas unit
    chainId:    1,              // which chain (prevents cross-chain replay)
    signature:  { v, r, s }    // your cryptographic signature
}
```
Key fields explained:
- Nonce: A counter. Your first tx is nonce 0, second is nonce 1, etc. Prevents someone from replaying my signed transaction multiple times
- Gas: Computation costs money. Every operation (adding numbers, storing data, transferring ETH) costs a certain amount of gas. I can set a limit on how much i'll pay.
- Data: This is empty for a simple ETH transfer. But when i call a smart contract function, this field contains the encoded function call

5. Blocks
Transactions are grouped into blocks. A block is:
```rs
Block #18,500,000 {
    header: {
        parentHash:    0x7f8e3...,    // hash of block #18,499,999
        stateRoot:     0x3a1b2...,    // hash of all account states after this block
        transactionsRoot: 0x9c4d...,  // hash of all txs in this block
        receiptsRoot:  0x5e6f7...,    // hash of all tx results
        timestamp:     1697045123,
        blockNumber:   18500000,
        gasUsed:       15,000,000,
        gasLimit:      30,000,000,
        baseFeePerGas: 25 gwei,
    },
    transactions: [ tx1, tx2, tx3, ... tx150 ],
}
```

# The Chain in Blockchain
Every block contains the hash of the previous block (`parentHash`). This creates a chain:
Block 0 ← Block 1 ← Block 2 ← Block 3 ← ... ← Block N
         (points     (points     (points
          back to     back to     back to
          Block 0)    Block 1)    Block 2)

Why this matters: If you change ANY data in Block 2, its hash changes. That means Block 3's `parentHash` no longer matches. And Block 4's no longer matches Block 3. I'd have to redo the entire chain from that point forward. This makes the history tamper-evident.

6. State - What the Blockchain Actually Stores
The blockchain isn't just a list of transactions. It maintains state - a snapshot of every account at the current moment.

# Two types of accounts:
Externally Owned Accounts (EOAs) - normal user wallets:
```rs
Account 0x742d... {
    nonce:    7,         // number of transactions sent
    balance:  5.2 ETH,   // how much ETH they own
}
```

Contract Accounts - smart contracts:
```rs
Account 0xDEAD... {
    nonce:    1,                    // number of contracts this contract created
    balance:  100 ETH,              // contracts can hold ETH too
    codeHash: 0xABC...,            // hash of the contract's bytecode
    storageRoot: 0xDEF...,         // root of this contract's storage trie
}
```

The World State Trie
All account states are organized in a Merkle Patricia Trie - a tree data structure where
- Each leaf is an account
- The root hash (`stateRoot`) is stored in the block headr
- I can prove any account's state by providing a path through the tree

                    stateRoot (in block header)
                   /          \
              branch            branch
             /     \           /     \
         account   account  account   account
         0x742d    0xABC    0xDEAD    0x123

The means the block header's `stateRoot` is a cryptographic commitment to the entire state pf every account. Change one account's balance by 1 wei, and the stateRoot changes.

7. Consensus - How Everyone Agrees
Thousands of nodes have copies of the chain. Who decides which transaction are valid? Which block comes next?

Proof of Stake (Ethereum's current system)
Validators lock up (stake) 32 ETH as collateral. Then:
- Every 12 seconds (one slot), a validator is randomly selected to propose a block
- The proposer collects pending transactions from the mempool (a waiting area), orders them into a block, and broadcasts it 
- A committee of other validators is randomly assigned to attest (vote) that the block is valid
- If 2/3+ of the committee attests, the block is accepted
- After 2 epochs (64 slots, ~12.8 minutes), the block is finalized - irreversible

What Keeps validators honest:
- Slashing: If a validator proposes two conflicting blocks or makes contradictory attestations, their staked ETH is partially or fully destroyed
- Inactivity leak: If a validator goes offline, they slowly lose ETH
- Rewards: Honest validators earn ETH for proposing and attesting correctly

The economic incentive: Cheating costs more thsn it gains 

# Proof of Work (Bitcoin, original Ethereum)
For context - the older system:
- Miners compete to find a number (nonce) that, when hashed with the block, produces a hash below a target
- This requires trillions of random guesses - pure brute force
- First to find it wins the right to propose the block and earns a reward
- The "difficulty" adjusts so blocks arrive roughly every 10 minutes (Bitcoin) or 12 seconds (old Ethereum)

Why Ethereum moved away: PoW wastes massive energy and rewards hardware investment, not network participation.

8. The Mempool Transaction Lifecycle

Here's what happens when you click "Send" in your wallet:
Step 1: Your wallet creates a transaction and signs it with your private key
            ↓
Step 2: The signed transaction is broadcast to the network via an RPC node
            ↓
Step 3: The transaction enters the MEMPOOL — a waiting room of unconfirmed txs
        (every node maintains its own version of the mempool)
            ↓
Step 4: A validator is selected to propose the next block
        They pick transactions from the mempool (usually highest gas first)
            ↓
Step 5: The validator orders the transactions, executes them against the current state,
        builds the block, and proposes it
            ↓
Step 6: Other validators attest to the block's validity
            ↓
Step 7: The block is added to the chain. Your transaction is now CONFIRMED.
            ↓
Step 8: After ~12.8 minutes, the block is FINALIZED — it's permanent history.

MEV (Macimal Extractable Value)
Because the block proposer chooses the order of transactiuons, they can profit by:
- Front-running: Seeing the big swap and placing their own before yours
- Sandwich attacks: Placing a buy before your swap and a sell after
- Arbitrage: Spotting price differences across DEXs and inserting their own trades

This is a huge topic in Ethereum. Flashbots and MEV-Boost exist to democratize this and reduce harm.

9. The EVM (Ethereum Virual Machine)
The EVM is the computer that runs on every Ethereum node. It's what makes Ethereum more than just money - it's a programmable blockchain.

What It Is
A stack-based virtual machine that executes bytecode. Every node runs the exact same computation and must arrive at the exact same result. It's deterministic - no randomness, no external data, no ambiguity.

How it Works
Solidity Code (human-readable)
        ↓  [Compiler]
EVM Bytecode (machine-readable)
        ↓  [Deployment Transaction]
Stored on-chain at a contract address
        ↓  [Someone calls the contract]
EVM executes the bytecode step by step

# The Stack, Memory, and Storage
The EVM has three places to put data:

STACK (temporary, 1024 items max, each 256-bit)
|--- Where computation happens
|--- PUSH, POP, ADD, MUL operations work here
|--- Free to use
|___ Gone when execution ends

MEMORY (temporary, byte-addressable, expandable)
|--- Like RAM - used during a single function call
|--- Costs gas to expand
|___ Gone when execution ends

STORAGE (permanent, key-value, 256-bit -> 256-bit)
|--- Persists between function calls - this IS the contract's state
|--- Extremely expensive (20,0000 gas to write a new slot)
|--- This is where balances, mappings, variables live
|___ Why gas optimization matters so much in Solidity

# Gas - The Fuel of Computation
Every EVM operation costs gas:
Operation            Gas Cost
─────────────────────────────
ADD (addition)           3
MUL (multiplication)     5
SLOAD (read storage)   2,100
SSTORE (write storage) 20,000  ← this is why storage is expensive
CREATE (deploy contract) 32,000
TRANSFER (send ETH)     21,000

# Why gas exists:
- Prevents infinite loops (you run out of gas)
- Makes spam expensive
- Comprenstates validators for computation

Gas price is a market: When the network is busy, gas prices go up (people bid higher to get included). When it's quiet, prices drop.

Transaction cost = gas units used x gas price per unit

Example: Simple transfer
21,000 gas x 30 gwei = 630,000 gwei = 0.00063 ETH = $2 (varies wildly)

10. Smart Contracts 
A smart contract is just a code stored on the blockchain that executes automatically when called. It's an account with code instead of a human

# Lifecycle
- Develper writes Solidity code
- Compiles to EVM bytecode
- Sends to a deployment transaction (to = null, data = bytecode)
- Network executes the constructor, stores the bytecode at a new address
- The contract now exists forever at that address
- Anyone can all its functions by sending transactions to that address

# Why they're powerful
- Trustless execution: The code runs exactly as written, no one can change it mid-execution
- Composability: Contracts can call other contracts (this is how DeFI works - Unisawp calls ERC-20 tokens, Aave calls price oracles, etc)
- Transparency: Anyone can read the code and verify what it does
- Immutability: Once deployed, the code can't be changed (unless you use a proxy pattern, which has tradeoffs)

11. Nodes & the P2P Network

# Types of Nodes
- Full Node
   * Stores the entire current state
   * Validates every new block and transaction
   * Doesn't necessarily store all historical data
   * This is what most people run

- Archieve Node
   * Stores every historical state at every block
   * Massive storage (10+ TB)
   * Needed for querying past states ("what was this balance at block 5 million?")

- Light Node
   * Stores only block headers
   * Asks full nodes for specific data when needed
   * Low resource - can run on a phone

# Peer-to-peer networking

Nodes discover each other through a gossip protocol:
Node A learns about a new transaction
    → Tells Node B and Node C
        → They each tell 3 more nodes
            → Within seconds, all ~6,000+ nodes have it
There's no central server. Nodes connect to random peers, share data, and collectively maintain the network

12. Forks

# Soft Fork
A rule change that's backward compatible. Old nodes can still paricipate but might not understand new features. Example: adding a new transaction type.

# Hard Fork
A rule change that's not backward compatible. All nodes must upgrade or they'll end up on a different chain. Example: Ethereum's merge from PoW to PoS

# Accidental Forks
Sometimes two validators propse valid blocks at the same time. The network temporaril has two versions of truth. This resolves naturally - the chain with more attestations wins, and the other is discarded (orphaned)

13. How it All Connects - A Complete Transaction

Let's trace a real scenario: You swap 1 ETH foe USDC on Uniswap.

- You connect your wallet to Uniswap's frontend

- The frontend reads Uniswap's contract state (pool reserves, price)

- You click "Swap" - the frontend constructs a transaction:
     {
        to: 0x Uniswap Router contract,
        data: swapExactETHForTokens(minAmountOut, path, deadline),
        value: 1 ETH,
        gas: 200,000
     }
- Your wallet signs with this with your private key and broadcasts it

- The transaction enters the mempool across the network

- A validator selects it for the nex block (you paid enough gas)
  MEV bots may see this and try to sandwich you

- The EVM executes the transaction:
  a. Uniswap Router receives the call
  b. Router calls the ETH/USDC pool contract
  c. Pool contract calculates the output using x*y=k formula
  d. Pool sends USDC to your address (updates the ERC-20 storage mapping)
  e. Pool receives your ETH
  f. Events are emitted (Transfer, Swap)
  g. Gas is deducted from your account

- The validator includes this executed transaction in the block

- Other validators attest - the block is accepted

- Your wallet sees the confirmed transaction
   Your ETH balance decreased, your USDC balance increased
   This state change is now part of the permanent blockchain history

