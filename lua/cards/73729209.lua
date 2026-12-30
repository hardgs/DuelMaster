-- GENERATED from src/game/scripts/gen/73729209.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(73729209, "Skill Successor", function(c)
  c:activate{
    speed = 2,
    description = "Target 1 face-up monster you control: it gains 400 ATK until the end of this turn.",
    condition = function(g) return (#g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end) > 0) end,
    operation = function(g)
      local pool = g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Boost 1 monster" })
      if truthy(#ts) then
        g:modifyStat(ts[1], { atk = 400 }, { duration = "end_turn" })
      end
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "Banish this card from your GY: 1 monster you control gains 400 ATK until the end of this turn.",
    condition = function(g) return (#g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end) > 0) end,
    limit = { count = 1, per = "duel" },
    cost = function(g)
      g:banish(g.card, { reason = "cost" })
    end,
    operation = function(g)
      local pool = g:monsters(g.player).filter(function(h) return not truthy(h.raw.faceDown) end)
      if not truthy(#pool) then
        return
      end
      local ts = g:selectCards({ from = pool, min = 1, max = 1, title = "Boost 1 monster" })
      if truthy(#ts) then
        g:modifyStat(ts[1], { atk = 400 }, { duration = "end_turn" })
      end
    end,
  }
end)
