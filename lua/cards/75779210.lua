-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75779210, "Vylon Epsilon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Equip Cards equipped to this card cannot be targeted by cards or effects.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 Equip Card equipped to this card to the Graveyard to target 1 monster your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
