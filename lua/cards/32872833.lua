-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32872833, "Parsec, the Interstellar Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If you control a Level 8 monster, you can Normal Summon this card without Tributing.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
