-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19684740, "Fairy Knight Ingunar", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 2 Xyz Materials from this card; return all other cards on the field to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
