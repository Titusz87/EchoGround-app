/// Categorizes the origin and verification trust level of an incident record.
///
/// Distinguishes simulated [test] alerts, verified [official] agency feeds,
/// citizen-submitted [community] reports, and unclassified [unknown] entries.
enum IncidentSource { test, official, community, unknown }
