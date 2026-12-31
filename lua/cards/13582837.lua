-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13582837, "Infernity Randomizer", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, while you have no cards in your hand, you can draw 1 card and reveal it.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "For a Monster Card drawn with this effect, inflict damage to your opponent equal to the Level of that monster x 200.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "level", mult = 200 })
    end,
  }
end)
