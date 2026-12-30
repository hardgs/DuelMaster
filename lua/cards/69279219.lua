-- GENERATED from src/game/scripts/gen/69279219.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(69279219, "My Body as a Shield", function(c)
  c:activate{
    speed = 3,
    description = "When your opponent activates a Spell/Trap Card or monster effect that would destroy a monster(s) on the field: Pay 1500 LP; negate the activation, and if you do, destroy it.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isMonster()) end,
    cost = function(g)
      g:damage(g.player, 1500, { reason = "cost" })
    end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = true })
    end,
  }
end)
