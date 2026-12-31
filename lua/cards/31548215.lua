-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31548215, "Gravedigger's Trap Hole", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a monster effect in their hand or GY, or when your opponent's banished monster effect is activated: Negate its effect, and if you do, inflict 2000 damage to your opponent.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "damage", n = 2000, who = "opponent" })
    end,
  }
end)
