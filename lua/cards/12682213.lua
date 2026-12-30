-- GENERATED from src/game/scripts/gen/12682213.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(12682213, "Iron Thunder", function(c)
  c:activate{
    speed = 3,
    description = "When a Spell/Trap Card, or monster effect, is activated on the field: Pay half your LP; negate the activation, and if you do, destroy that card, then destroy any other cards in the same column the destroyed card was in, that are in the Monster Zones or Spell & Trap Zones.",
    condition = function(g) return ((not (not truthy(g.chainLink)) and (g.chainLink.player ~= g.player)) and g.chainLink.card.isMonster()) end,
    cost = function(g)
      local p = math.floor((g:lp(g.player) / 2))
      if (p < 1) then
        return false
      end
      g:damage(g.player, p, { reason = "cost" })
    end,
    operation = function(g)
      g:negate(g.chainLink, { destroy = true })
    end,
  }
end)
