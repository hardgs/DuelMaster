-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27408609, "Golden Homunculus", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains 300 ATK and DEF for each of your banished cards.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
