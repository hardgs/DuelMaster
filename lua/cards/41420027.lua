-- GENERATED from src/game/scripts/gen/41420027.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(41420027, "Solemn Judgment", function(c)
  c:trigger{
    event = "summoned",
    speed = 3,
    description = "When a monster(s) would be Summoned, OR a Spell/Trap Card is activated: Pay half your LP; negate the Summon or activation, and if you do, destroy that card.",
    condition = function(g) return (truthy(g.eventCard) and ((g.eventCard.controller ~= g.player))) end,
    cost = function(g)
      local p = math.floor((g:lp(g.player) / 2))
      if (p < 1) then
        return false
      end
      g:damage(g.player, p, { reason = "cost" })
    end,
    operation = function(g)
      if truthy(g.eventCard) then
        g:destroy(g.eventCard)
      end
    end,
  }
end)
