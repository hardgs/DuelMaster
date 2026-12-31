-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61864793, "Earthquake Giant", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "Once per turn, when the battle position of this card is changed, you can select 1 monster your opponent controls and change its battle position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
