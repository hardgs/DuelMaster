-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94585852, "Pandemonium", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Neither player has to pay Life Points during the Standby Phase for \"Archfiend\" monsters. Each time a player's \"Archfiend\" monster(s) is destroyed and sent to the Graveyard, except by battle, that player can add 1 \"Archfiend\" monster from their Deck to their hand that is a lower Level than the destro",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
