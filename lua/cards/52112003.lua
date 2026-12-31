-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52112003, "Card Advance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Look at up to 5 cards from the top of your Deck, then place them on the top of the Deck in any order. You can Tribute Summon 1 monster in addition to your Normal Summon/Set this turn. (You can only gain this effect once per turn.)",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
