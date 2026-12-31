-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52286175, "Trap Reactor Y FI", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a Trap Card, you can destroy the Trap Card and inflict 800 damage to your opponent.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isTrap() end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
