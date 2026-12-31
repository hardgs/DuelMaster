-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16589042, "Swift Gaia the Fierce Knight", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this is the only card in your hand, you can Normal Summon it without Tributing.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
