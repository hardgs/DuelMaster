-- GENERATED from src/game/scripts/gen/61740673.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(61740673, "Imperial Order", function(c)
  c:activate{
    speed = 3,
    description = "Negate all Spell effects on the field. Once per turn, during the Standby Phase, you must pay 700 LP (this is not optional), or this card is destroyed.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isSpell()) end,
    cost = function(g)
      g:damage(g.player, 700, { reason = "cost" })
    end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = false })
    end,
  }
end)
