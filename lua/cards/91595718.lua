-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91595718, "Book of Secret Arts", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "A Spellcaster-Type monster equipped with this card increases its ATK and DEF by 300 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
