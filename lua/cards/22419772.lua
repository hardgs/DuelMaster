-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22419772, "Fairy Guardian", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Tribute this face-up card to return 1 Spell Card sent to your Graveyard by your opponent's card effect during this turn to the bottom of your Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "grave", filter = { kind = "spell" }, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
