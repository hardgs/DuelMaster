-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88494120, "Unbreakable Spirit", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control only 1 face-up monster: Target that monster; until the end of this turn, it gains ATK equal to the ATK of the monster your opponent currently controls with the lowest ATK (your choice, if tied).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "statPer", sel = { t = "target", n = { min = 1, max = 99, all = true } }, source = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" } }, key = "atk", dur = "permanent" })
    end,
  }
end)
