# Meowakin
Observability engineer. A decade of experience in production monitoring and operations across networking devices, Windows, Linux, and Kubernetes infrastructure.

## Why I care about this

Most of that decade was spent on the operator side: platforms, thresholds, alert routing, incident response. During that time, I explored data and designed monitoring around the gaps in that data. I found that my best work was always when I understood what that data could (and more importantly, could not) tell us.

That's what drew me to the model Honeycomb argues for — wide events, high cardinality treated as a feature rather than a cost, and the core analysis loop as the actual unit of work. Observability as the ability to answer questions you didn't plan for, without shipping new code to answer them.

The version I keep coming back to: **developer intent should stay legible all the way into production.**

## Projects

idle-dps — an idle simulation I'm using as an instrumentation testbed. Traces, metrics and logs over OTLP; wide-event span design; sampling and cardinality policy written down as repo standards rather than left implicit. The game is scaffolding. The telemetry is the point. Likely to see a new incarnation soon (tm) that can better simulate a set of services interacting with one another, and hopefully introduce emergent behavior to the mix.

homelab — a containerized Ansible control node and the infrastructure it configures. Currently includes an OTel Collector set to feed any telemetry I generate to Honeycomb.

## Currently

Recently acquired my GitHub Foundations certification, and setting my eyes on a certification from CNCF's inventory.
