-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87844926, "Soul Levy", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can only control 1 \"Soul Levy\". Each time your opponent Special Summons a monster(s), send the top 3 cards of your opponent's Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
