-- GENERATED from src/game/scripts/gen/23002292.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(23002292, "Red Reboot", function(c)
  c:activate{
    speed = 3,
    description = "When your opponent activates a Trap Card: Negate the activation, and if you do, Set that card face-down, then they can Set 1 other Trap directly from their Deck. For the rest of this turn after this card resolves, your opponent cannot activate Trap Cards. You can activate this card from your hand by paying half your LP.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isTrap()) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
