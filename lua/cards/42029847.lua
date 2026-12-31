-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42029847, "Serenade the Melodious Diva", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card can be treated as 2 Tributes for the Tribute Summon of a Fairy-Type monster. After this card is Special Summoned to your side of the field, you can Normal Summon 1 \"Melodious\" monster during your Main Phase this turn, in addition to your Normal Summon/Set. (You can only gain this effect on",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Fairy", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
