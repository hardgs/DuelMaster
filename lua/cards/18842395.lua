-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18842395, "Power Invader", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If your opponent controls 2 or more monsters, you can Normal Summon this card without Tributing.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
