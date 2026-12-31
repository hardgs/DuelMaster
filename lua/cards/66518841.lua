-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66518841, "Prideful Roar", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During damage calculation, if your monster battles an opponent's monster with a higher ATK: Pay LP equal to the difference in ATK; your monster gains ATK equal to that difference +300, during damage calculation only.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
