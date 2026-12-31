-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65107325, "Sour Scheduling - Red Vinegar Vamoose", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card only if your opponent controls a card in this Set card's column; return all other cards in this card's column to the hand. Neither player can use the unused zones in this card's column. You can only control 1 \"Sour Scheduling - Red Vinegar Vamoose\".",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
