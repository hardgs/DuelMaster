-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23002292, "Red Reboot", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a Trap Card: Negate the activation, and if you do, Set that card face-down, then they can Set 1 other Trap directly from their Deck. For the rest of this turn after this card resolves, your opponent cannot activate Trap Cards. You can activate this card from your hand by",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isTrap() end,
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "lock", who = "opponent", kind = "trap", dur = "end_turn" })
    end,
  }
end)
