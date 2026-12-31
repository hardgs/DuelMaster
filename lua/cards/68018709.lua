-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68018709, "Condemned Maiden", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "During your opponent's turn, you can activate 1 Quick-Play Spell Card from your hand. You can only use this effect of \"Condemned Maiden\" once per Duel.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
