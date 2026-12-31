-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2295831, "Symbol of Friendship", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase 1 that same turn: You can activate this card from your hand; reveal 1 card from your Deck, and add it to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
