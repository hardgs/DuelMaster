-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57046845, "Gearfried the Swordmaster", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time an Equip Card(s) is equipped to this card: Target 1 monster your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
