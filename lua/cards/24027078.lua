-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24027078, "Morgan, the Enchantress of Avalon", function(c)
  c:quick{
    range = { "monster", "hand" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect, while you control a \"Noble Knight\" monster and a \"Noble Arms\" Equip Spell (Quick Effect): You can send this card from your hand to the GY; destroy 1 \"Noble Arms\" Equip Spell you control, and if you do, negate the activation.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "noble arms" }, kind = "spell" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "negate" })
    end,
  }
end)
