-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72566043, "Litmus Doom Swordsman", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this Ritual Summoned card in its owner's control is destroyed by your opponent's card: You can target 1 Trap in either GY; Set it to your Spell & Trap Zone.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { kind = "trap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
