-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64973287, "Dinomist Pteran", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "If another \"Dinomist\" card(s) you control would be destroyed by battle or an opponent's card effect, you can destroy this card instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle: You can add 1 \"Dinomist\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dinomist" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
