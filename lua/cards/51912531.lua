-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51912531, "Mystic Macrocarpa Seed", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can target 1 EARTH monster on the field; reduce its Level by 1.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { attribute = "EARTH", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
    end,
  }
end)
