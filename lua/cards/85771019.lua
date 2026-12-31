-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85771019, "Darklord Asmodeus", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 Fairy-Type monster from your Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Fairy", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
