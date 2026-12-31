-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23265313, "Cost Down", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 card; for the rest of this turn, reduce the Levels of all monsters in your hand by 2 (even after they are Summoned).",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, delta = -2, dur = "end_turn" })
    end,
  }
end)
