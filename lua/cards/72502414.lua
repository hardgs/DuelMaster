-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72502414, "Xyz Agent", function(c)
  c:ignition{
    range = { "grave" },
    description = "If this card is in your Graveyard: You can target 1 \"Utopia\" Xyz Monster you control; attach this card from the Graveyard to it as an Xyz Material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "utopia" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
