-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49776811, "Shining Piecephilia", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "At the end of the Damage Step, if this card battled an opponent's monster: You can place 1 Piece Counter on this card (max. 4), then you can apply the following effect, based on the number of Piece Counters on it.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1: Place 1 monster from your Deck on top of your Deck.", "2: Draw 1 card.", "3: Add 1 monster from your Deck to your hand.", "4: Add 1 card from your Deck to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "top" })
      end
      if opt == 2 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 3 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 4 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
