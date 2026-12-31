-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54880296, "Yosenju Wind Worship", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control 3 or more \"Yosenju\" Monster Cards with different names: Return as many \"Yosenju\" Monster Cards you control to the hand as possible, then you can draw until you have 5 cards in your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "yosenju" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
