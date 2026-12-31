-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36322312, "Boot-Up Admiral - Destroyer Dynamo", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or card effects while you control a \"Gadget\" monster or a \"Gadget\" Monster Card equipped to a monster.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 other card on the field; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
