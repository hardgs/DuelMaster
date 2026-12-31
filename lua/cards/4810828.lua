-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4810828, "Sauravis, the Ancient and Ascended", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a card or effect that targets a monster you control (Quick Effect): You can discard this card; negate the activation.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "When your opponent would Special Summon a monster(s) (Quick Effect): You can return this card to the hand; negate the Special Summon, and if you do, banish that monster(s).",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
