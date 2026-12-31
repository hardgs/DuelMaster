-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92107604, "Runick Fountain", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you activate a \"Runick\" Quick-Play Spell Card: You can target up to 3 \"Runick\" Quick-Play Spells in your GY; place them on the bottom of your Deck in any order, then draw the same number of cards.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "grave", who = "me", filter = { names = { "runick" }, isQuickPlay = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
