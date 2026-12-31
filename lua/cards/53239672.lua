-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53239672, "Spirit Barrier", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "While you control a monster, you take no battle damage.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
