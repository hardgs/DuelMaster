-- GENERATED from src/game/scripts/gen/52038441.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(52038441, "Ghost Mourner & Moonlit Chill", function(c)
  c:quick{
    range = { "hand" },
    description = "If your opponent Special Summons a monster(s) face-up (except during the Damage Step): You can discard this card, then target 1 of those face-up monsters; negate its effects until the end of this turn, also if that face-up monster leaves the field this turn, its controller takes damage equal to its original ATK. You can only use this effect of \"Ghost Mourner & Moonlit Chill\" once per turn.",
    condition = function(g) return (not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) end,
    cost = function(g)
      g:sendToGrave(g.card, { reason = "cost" })
    end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
