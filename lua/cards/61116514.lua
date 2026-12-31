-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61116514, "Palm Ryzeal", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during damage calculation, if this card battles an opponent's monster: You can send 1 Level 4 monster from your hand or Deck to the GY, and if you do, this card gains ATK equal to that monster's ATK, until the end of the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "deck", "hand" }, filter = { kind = "monster", level = 4 }, n = { min = 1, max = 1 } } })
    end,
  }
end)
