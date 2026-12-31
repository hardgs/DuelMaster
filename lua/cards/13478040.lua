-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13478040, "Rodenut", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can remove 1 Nut Counter from this card to target 1 monster your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
