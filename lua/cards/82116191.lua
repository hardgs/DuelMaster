-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82116191, "Gigantic Cephalotus", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK each time a Plant-Type monster is sent from the field to the Graveyard.",
    stat = { atk = 200 },
  }
end)
