-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25096909, "Simultaneous Equation Cannons", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Banish 1 Fusion Monster and 2 Xyz Monsters with the same Rank from your Extra Deck, whose combined Level and Ranks equal the total number of cards in both players' hands and on the field, then you can apply this effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Return 2 of your banished monsters to the Extra Deck (1 Xyz and 1 Fusion) whose " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "banished", filter = { kind = "monster" }, n = { min = 2, max = 2 } }, pos = "shuffle" })
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
