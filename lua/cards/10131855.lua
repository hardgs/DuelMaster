-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10131855, "Dark World Brainwashing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "When an opponent's monster activates its effect, if you have 3 or more cards in your hand (except during the Damage Step): You can target 1 \"Dark World\" monster on the field; return it to the hand, and if you do, the activated effect becomes \"Discard 1 random card from your opponent's hand\".",
    condition = function(g) return #g:hand(g.player) >= 3 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "dark world" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
