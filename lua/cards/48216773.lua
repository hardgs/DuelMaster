-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48216773, "Compulsory Escape Device", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each player chooses 1 monster they control, then shuffles it into the Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
