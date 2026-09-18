// Landing-page brand + attribution rules (pure logic, no I/O).
//
// Spec: POC ch.3.1 Organic Acquisition & Attribution + LOCKED Q30-Q35.
// - Free-roamers (no agentID) attach to the house agent ("Learnease").
// - Invite links render the joining agent's brand instead.
// - Every user carries acquired_via + owning_agent_id; invite codes override
//   organic attribution within a 30-day window (Q31).
// - Unknown invite codes fall back to the house brand — visitors are never
//   stranded (cf. "never left agent-less", ch.1).

/// Public brand shown on the landing page.
class AgentBrand {
  final String code;
  final String name;
  final String tagline;

  const AgentBrand({
    required this.code,
    required this.name,
    required this.tagline,
  });

  bool get isHouse => code == AgentBrand.houseCode;
  static const String houseCode = 'house';
}

/// The auto-provisioned house agent brand (Q30).
const AgentBrand houseBrand = AgentBrand(
  code: AgentBrand.houseCode,
  name: 'Learnease',
  tagline:
      'Live classes in small groups, rolling 4-week cycles, and progress you can actually see.',
);

/// Phase-0 stub brand directory. Sprint 1 replaces this with a real
/// per-agent lookup (agent profile + brand settings).
const Map<String, AgentBrand> inviteBrands = {
  'bright': AgentBrand(
    code: 'bright',
    name: 'Bright Academy',
    tagline:
        'Bright Academy on Learnease — live classes in small groups with clear per-cycle plans.',
  ),
};

/// Resolves the landing brand for an invite code. Unknown/empty codes fall
/// back to the house brand.
AgentBrand resolveBrand(String? inviteCode) {
  final code = inviteCode?.trim().toLowerCase();
  if (code == null || code.isEmpty) return houseBrand;
  return inviteBrands[code] ?? houseBrand;
}

/// How a visitor was acquired (mirrors the future user fields).
enum AcquiredVia { organic, invite }

/// Attribution decision carried into signup.
class Attribution {
  final AcquiredVia acquiredVia;
  final String owningAgentId;
  final String? inviteCode;

  const Attribution({
    required this.acquiredVia,
    required this.owningAgentId,
    this.inviteCode,
  });
}

/// Resolves attribution per Q31: a fresh invite code (or one captured within
/// the last 30 days) overrides organic; anything older falls back to organic
/// attached to the house agent. [capturedAt] is when the invite was first
/// seen (from the `le_attrib` cookie); null means "just clicked".
Attribution resolveAttribution({
  String? inviteCode,
  DateTime? capturedAt,
  required DateTime now,
}) {
  final code = inviteCode?.trim().toLowerCase();
  if (code != null && code.isNotEmpty) {
    final age = capturedAt == null ? Duration.zero : now.difference(capturedAt);
    if (!age.isNegative && age <= const Duration(days: 30)) {
      return Attribution(
        acquiredVia: AcquiredVia.invite,
        owningAgentId: 'agent:$code',
        inviteCode: code,
      );
    }
  }
  return const Attribution(
    acquiredVia: AcquiredVia.organic,
    owningAgentId: 'house',
  );
}

/// Template values for `web/templates/landing.html`.
Map<String, String> landingValues(AgentBrand brand) {
  final initial = brand.name.isEmpty ? 'L' : brand.name[0].toUpperCase();
  return {
    'brandName': brand.name,
    'brandTagline': brand.tagline,
    'inviteCode': brand.isHouse ? '' : brand.code,
    'inviteBanner': brand.isHouse
        ? ''
        : '<div class="invite-banner" role="note">'
              '<span class="invite-mark" aria-hidden="true">$initial</span>'
              '<span>You were invited by <strong>${brand.name}</strong> — '
              'your demo and cycle stay with them.</span></div>',
  };
}
