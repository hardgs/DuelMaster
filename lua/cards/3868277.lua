-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3868277, "TGX3-DX2", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 3 \"T.G.\" monsters in your Graveyard; shuffle all 3 into your Deck, then draw 2 cards.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "t.g." }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
