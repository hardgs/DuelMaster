-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62487836, "White Howling", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control a WATER monster: Target 1 Spell in your opponent's GY; banish it, and if you do, for the rest of this turn negate all Spell effects on your opponent's field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { kind = "spell" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
