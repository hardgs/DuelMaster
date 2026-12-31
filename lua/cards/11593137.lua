-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11593137, "Chaos Trap Hole", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a LIGHT or DARK monster(s) would be Summoned: Pay 2000 LP; negate the Summon of the LIGHT and DARK monster(s), and if you do, banish it.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
