-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28654932, "Deep Dark Trap Hole", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a Level 5 or higher Effect Monster(s) is Special Summoned: Banish that Level 5 or higher Effect Monster(s).",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", levelMin = 5, isEffect = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
