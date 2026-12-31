-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58607704, "Fiend's Hand Mirror", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Switch the opponent's Spell Card effect that targets 1 Spell or Trap Card to another correct target.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
