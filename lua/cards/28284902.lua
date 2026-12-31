-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28284902, "Morphtronic Monitron", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "summoned",
    description = "When a \"Morphtronic\" monster is Summoned, you can change it to face-up Defense Position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
