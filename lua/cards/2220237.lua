-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2220237, "Secure Gardna", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "After this card is Special Summoned, you take no effect damage for the rest of this turn. Once per turn, if you would take battle or effect damage, you take no damage. Cannot be used as Link Material. You can only control 1 \"Secure Gardna\".",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
