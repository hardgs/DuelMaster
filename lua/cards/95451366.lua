-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95451366, "Exhausting Spell", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Remove all Spell Counters on both sides of the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
