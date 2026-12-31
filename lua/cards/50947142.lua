-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50947142, "Scrap-Iron Signal", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a monster effect, while you control a Synchro Monster that lists a Synchro Monster as material: Negate the activation, also, after that, Set this card face-down instead of sending it to the GY.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
