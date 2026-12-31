-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30834988, "All-Out Attacks", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "special_summoned",
    mandatory = true,
    description = "If a monster(s) is Special Summoned while this card is face-up on the field: Change that monster to face-up Attack Position, and must attack, if able, during the turn they are Special Summoned.",
    condition = function(g) return true end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
