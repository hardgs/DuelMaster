-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24207889, "There Can Be Only One", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each player can only control 1 monster of each Type. If a player controls 2 or more monsters of the same Type, they must send some to the GY so they control no more than 1 monster of that Type.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
