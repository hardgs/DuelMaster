-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16229315, "Gale Dogra", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can pay 3000 Life Points to send 1 monster from your Extra Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
