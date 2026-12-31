-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75991898, "Lavalval Dragon", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can shuffle 2 \"Laval\" monsters from your Graveyard into your Main Deck to target 1 card your opponent controls; return it to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
