-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98792570, "Gift of the Martyr", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 1 monster on your side of the field to the Graveyard. Select 1 monster on your side of the field. The selected monster gains ATK equal to the ATK of the sent monster until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
