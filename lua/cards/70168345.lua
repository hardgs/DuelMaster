-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70168345, "Dark Magic Twin Burst", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Dark Magician\" you control; it gains ATK equal to the combined ATK of all \"Dark Magician Girl\" currently on the field and in the GYs, until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "dark magician" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "statPer", sel = { t = "target", n = { min = 1, max = 99, all = true } }, source = { t = "cards", who = "both", where = "grave", filter = { names = { "dark magician girl" }, kind = "monster" } }, key = "atk", dur = "permanent" })
    end,
  }
end)
