-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9581215, "Chain Hole", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a monster effect in response to a card or effect activation: Negate that opponent's effect, then, your opponent can banish 1 card from their hand or Deck with the same original name as that negated card. If they did not, you can banish 1 random card from their hand.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = { "deck", "hand" }, filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
