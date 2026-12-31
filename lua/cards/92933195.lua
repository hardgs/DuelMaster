-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92933195, "Mist Valley Windmaster", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "Once per turn, if both players have 5 or more cards in their hand, you can activate this effect to make both players send cards from their hand to the Graveyard until they have 4 cards.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
