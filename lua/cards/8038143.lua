-- GENERATED from src/game/scripts/gen/8038143.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(8038143, "Tachyon Transmigration", function(c)
  c:activate{
    speed = 3,
    description = "If you control a \"Galaxy-Eyes\" monster: Negate the activations of your opponent's Spell/Trap Cards and monster effects activated before this card in this Chain, and if you do, shuffle the negated cards on the field into the Deck. If you control a \"Galaxy-Eyes Tachyon Dragon\" monster, you can activate this card from your hand.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isMonster()) end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
