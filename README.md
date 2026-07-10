# detect-node-docker-compose — the discovery detection fixture

A **purpose-built, marker-bearing** repository the Phase 0.4 Pi harness
(`scripts/verify-phase-04-pi.sh`, Part 1) points `DETECT_REPO` at. It exists so
detection can be verified against a target whose contents we control and whose
findings we can assert **exactly** — not "≥1 finding" against a heavy, unpinned
real project like `expressjs/express` (that was F11's mistake: express is large,
network-fragile on the Pi, and moves under you).

## The three files, and the findings they must produce

| File | Marker → finding id | Notes |
|------|---------------------|-------|
| `package.json` | `discovery.node_js` | No deps — keep it that way, or Next/Vite detection adds findings the harness does not expect. |
| `Dockerfile` | `discovery.docker_containerized` | Presence only; contents are irrelevant to detection. |
| `docker-compose.yml` (services `web`, `db`) | `discovery.docker_compose_service_web`, `discovery.docker_compose_service_db` | Exactly two services → `services_detected = 2`. |

So a correct discovery run against this fixture persists **exactly four**
findings (`markers_found = 4`), `services_detected = 2`, `status = ok`. Those are
the numbers Part 1 asserts. Do not edit these files without updating the
assertions in the harness — the coupling is deliberate.

## Why it is not served locally

The Pi harness runs against the production stack with **no drill overlay**
(`PI_ONLY`), because the phase needs real egress for the clone-memory and
oversize tests. The worker therefore cannot reach a host-served `file://` repo or
`host.docker.internal`; a detection target has to be a public git URL like any
other clone. So this fixture is published **once** as its own tiny repo:

```sh
# one-time, from a checkout of this directory:
cd test/fixtures/detect-node-docker-compose
git init -q && git add . && git commit -qm "detect fixture"
gh repo create Nawafalzanbaqi/eos-detect-fixture --public --source=. --push
```

After that, `DETECT_REPO` defaults to
`https://github.com/Nawafalzanbaqi/eos-detect-fixture.git`. Point it elsewhere by
exporting `DETECT_REPO` before running the harness. The bytes here are the source
of truth; the published repo is a mirror of them.
