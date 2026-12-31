-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40383551, "Cold Feet", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "You cannot activate, Set, or use the effects of any Spell/Trap Cards this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
