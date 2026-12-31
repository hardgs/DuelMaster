-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62980542, "Destruction of Destiny", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Send 3 cards from the top of your Deck to the Graveyard, and take 1000 damage for each Spell or Trap Card sent to the Graveyard this way.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 3, max = 3 } } })
    end,
  }
end)
