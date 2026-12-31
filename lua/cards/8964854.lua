-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8964854, "Combination Attack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During a Battle Phase, you can use this effect on 1 monster that has attacked this turn and is equipped with a Union Monster. Change the Union Monster back to a monster in face-up Attack or Defense Position. Also, the monster that was equipped with the Union Monster may attack again this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
