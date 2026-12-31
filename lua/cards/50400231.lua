-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50400231, "Satellite Cannon", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle with a Level 7 or lower monster.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your End Phases: This card gains 1000 ATK.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
