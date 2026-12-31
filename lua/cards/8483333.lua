-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8483333, "Mosaic Manticore", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "During the Standby Phase of your next turn after you Tribute Summoned this face-up card on the field: Special Summon, from the Graveyard, as many monster(s) as possible that were used for its Tribute Summon. They cannot declare an attack, and their effects are negated.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
