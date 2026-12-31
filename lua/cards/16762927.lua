-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16762927, "Gravekeeper's Servant", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Your opponent must send 1 card from the top of their Deck to the Graveyard to declare an attack.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
