-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36352429, "Vampire Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this Tribute Summoned card is sent from the field to the Graveyard: You can add 1 Level 4 or lower monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
