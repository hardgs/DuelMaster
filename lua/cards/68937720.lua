-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68937720, "Mind Drain", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by paying 1000 LP. Effects of monsters in the hand cannot be activated.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
