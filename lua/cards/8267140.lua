-- GENERATED from src/game/scripts/gen/8267140.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(8267140, "Cosmic Cyclone", function(c)
  c:activate{
    speed = 1,
    description = "Pay 1000 LP, then Target 1 Spell/Trap on the field; banish it.",
    condition = function(g) return ((g:lp(g.player) > 1000) and (#g:spellTraps("both") > 0)) end,
    cost = function(g)
      g:damage(g.player, 1000, { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:spellTraps("both")
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Banish Spell/Trap" })
      if truthy(#ts) then
        g:banish(ts)
      end
    end,
  }
end)
