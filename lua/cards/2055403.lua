-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2055403, "Time-Space Trap Hole", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "special_summoned",
    mandatory = true,
    description = "When your opponent Special Summons a monster(s) from the hand or Extra Deck: Shuffle that monster(s) into the Deck, then you lose 1000 LP for each returned monster.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
