-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71829750, "Serpentine Princess", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this face-up card is returned from the field to your Deck, select and Special Summon 1 Level 3 or lower monster from your Deck to your side of the field. Then shuffle your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
