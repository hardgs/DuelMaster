-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38625110, "Let's Go Together", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you have no \"Let's Go Together\" in your face-up field, GY, nor banishment: Banish 7 cards from the top of your Deck, face-down; make your opponent banish 7 cards from their Extra Deck and/or top of their Deck, face-down, and they must declare how many are banished from each beforehand.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = { "extra", "deck" }, filter = {}, n = { min = 7, max = 7 } } })
    end,
  }
end)
