-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28112535, "Toon Barrel Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control \"Toon World\" and your opponent controls no Toon monsters, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 card on the field; toss a coin 3 times and destroy it if at least 2 of the results are Heads.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
