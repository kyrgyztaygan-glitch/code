# TAYGAN — Technical & Architecture Specification (Godot 4)

## 1. Network and server architecture

### 1.1 Server-authoritative direction

Important game state should be calculated and validated by the server. The client sends player intent (movement input, skill activation); the server validates movement, collisions, attack timing, damage and resulting state before distributing confirmed updates.

GDScript is the primary language for the first prototype. C# remains a possible optimization tool only after profiling; no specific speed-up is promised.

### 1.2 Network transport

**ENet — Candidate:** primary candidate for real-time gameplay networking (UDP with channels and reliability options).

WebSockets / HTTP are optional for service operations (authentication, store operations, REST APIs) or web exports; they are not mandatory for Android gameplay.

### 1.3 Infrastructure phases

1. First prototype: one dedicated server process; Spatial Grid runs in memory on that server.
2. Later: cluster by regions/zones, with location servers owning bounded areas.
3. Future: distributed server network with load balancing and character handoff between servers.

These are architectural stages, not a claim that such infrastructure already exists.

## 2. Data integrity and duplicate-item protection

### 2.1 Storage and transactions

**PostgreSQL — Candidate** for the first network prototype. Local offline mechanics tests may run without a permanent database.

Individual non-stackable item instances receive server-generated item_instance_id UUIDs with a database UNIQUE constraint. Stackable consumables (potions, ore, arrows) use quantities in inventory records.

Keep these responsibilities separate:
- PostgreSQL WAL: database durability/recovery log, not the game business audit log.
- Game Audit Log: application-level record of trades, item transfers, auction operations and inventory changes.
- Idempotency keys: prevent duplicate processing of the same business operation.

An idempotency key should be scoped (for example account_id + operation_type + key). The server atomically checks the key, performs the operation and stores the result in one transaction.

Redis, if used, is a cache for sessions and temporary state, not the only permanent inventory store.

### 2.2 UUID conflicts

1. A conflicting UNIQUE insert rejects/rolls back only the disputed transaction.
2. The original legitimate item remains untouched.
3. The suspicious operation is recorded in an application incident log.
4. Quarantine applies only to a separately identified suspicious record after review; do not automatically lock an account merely because a duplicate insert was rejected.

The client must not assign trusted item IDs.

## 3. NPC simulation and load testing

Nearby NPCs may use fuller navigation and state-machine logic within the performance budget. Distant NPCs use Low-Tick simulation or aggregate schedule updates. A later World Simulation Service may own background life-cycle calculations.

Network load tests must distinguish:
- connected clients;
- total entities in the world;
- entities synchronized to each client after Interest Management filtering.

Measure server CPU time, RTT/latency, traffic per client and stability at target update rates. 50+ connected clients and 30–60 Hz are testing targets, not guarantees.

## 4. Godot 4 rendering pipeline

Godot 4 separates Rendering Method from Rendering Driver. Driver availability depends on platform, device, OS and engine build.

- **Compatibility (Approved baseline):** OpenGL; OpenGL ES 3.0 on Android and OpenGL 3.3 on desktop. Initial local prototype target.
- **Mobile:** possible Vulkan or other platform-supported driver paths depending on device/build; profile separately.
- **Forward+:** higher-quality desktop profile where supported; not assumed to be the mobile baseline.

Viewport Scale can be used in a custom dynamic-resolution implementation, but automatic scaling logic is not assumed to be provided out of the box. It requires custom logic and empirical measurements.

## 5. Security boundary

A local GDScript method is not a production security boundary. Trust changes, evidence verification, inventory, currency, rewards and investigation outcomes must be server-authoritative in a networked game. Clients should receive read-only state and submit requests, not authoritative results.
