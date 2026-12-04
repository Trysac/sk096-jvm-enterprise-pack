# Routing rules

Each rule maps detected markers to a component skill. A skill is routed only when the project is a JVM project.

## R-ROUTE-01 sk073 schema-index-design-review
Routed when db=yes. Skipped with `no-db-markers` otherwise. It runs first because later skills reuse its data model.

## R-ROUTE-02 sk087 multitenant-saas-isolation-review
Routed when db, tenant or queue is yes. Skipped with `no-tenant-data-markers` otherwise.

## R-ROUTE-03 sk088 webhook-payment-idempotency-review
Routed when payment=yes. Skipped with `no-payment-markers` otherwise (the plain-java-no-payments fixture).

## R-ROUTE-04 sk092 contract-testing-pact
Routed when OpenAPI, Pact, client, controller, Feign or queue names exist. Skipped with `no-integration-markers`.

## R-ROUTE-05 sk089 strangler-refactor-plan
Always routed for a JVM project; it runs last on the high-severity findings.

## R-ROUTE-06 not a JVM project
route=none and skipped=none. Tell the user nothing applies.

## Limits
Detection uses file names only. Names such as billing may over-match; the agent confirms the route with the user.
