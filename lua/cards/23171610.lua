-- GENERATED from src/game/scripts/gen/23171610.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(23171610, "Limiter Removal", function(c)
  c:activate{
    description = "Double the ATK of all Machine monsters you control, until the end of this turn. Destroy them during the End Phase.",
    condition = function(g) return (#g:monsters(g.player).filter(function(h) return (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "machine") end) > 0) end,
    operation = function(g)
      local ms = g:monsters(g.player).filter(function(h) return (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "machine") end)
      for _, m in ipairs(ms) do
        g:modifyStat(m, { atk = m.atk }, { duration = "end_turn" })
      end
      g:setFlag(g.card, "limiter", g.turn)
    end,
  }
  c:trigger{
    event = "turn_end",
    range = { "field" },
    mandatory = true,
    description = "End Phase: destroy those Machine monsters.",
    condition = function(g) return (g:flag(g.card, "limiter") == g.turn) end,
    operation = function(g)
      g:destroy(g:monsters(g.player).filter(function(h) return (tostring((truthy(h.race) and h.race or (""))).toLowerCase() == "machine") end))
    end,
  }
end)
