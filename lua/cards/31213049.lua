-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31213049, "XX-clusion", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a monster effect in their hand: Negate that activation, then if they have any cards in their hand, you discard 1 card from their hand (of their choice).",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
