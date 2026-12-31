-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1435851, "Dragon Treasure", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "A Dragon-Type monster equipped with this card increases its ATK and DEF by 300 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
