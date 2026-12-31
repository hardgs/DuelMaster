-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46967601, "Cursed Bill", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "destroyed",
    description = "When the equipped monster is destroyed and this card is sent to the Graveyard, inflict damage to the player who controlled the equipped monster, equal to the monster's original DEF.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
