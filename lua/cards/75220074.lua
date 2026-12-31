-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75220074, "Armed Dragon, the Armored Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "When this card destroys an opponent's monster by battle: You can Special Summon 1 Level 5 or lower WIND Dragon monster from your hand or Deck, except \"Armed Dragon, the Armored Dragon\", but it cannot attack directly this turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { race = "Dragon", attribute = "WIND", kind = "monster", levelMax = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
