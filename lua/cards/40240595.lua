-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40240595, "Cocoon of Evolution", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 \"Petit Moth\" you control; equip this card from your hand to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "petit moth" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
