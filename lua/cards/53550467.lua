-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53550467, "Noble Knight Drystan", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Noble Arms\" Equip Spell Card is equipped to this card: Target 1 face-up card on the field; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
