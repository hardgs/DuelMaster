-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67231737, "Link Bumper", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, at the end of the Damage Step, if your monster this card points to attacked an opponent's Link Monster: You can activate this effect; the monster that attacked gains 1 additional attack on an opponent's Link Monster during this Battle Phase for each Link Monster you currently control,",
  }
end)
