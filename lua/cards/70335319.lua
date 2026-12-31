-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70335319, "All-Eyes Phantom Dragon", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a Spell/Trap Card or effect (Quick Effect): You can send 1 Spell/Trap you control to the GY; negate the activation.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isSpell() end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { kind = "spelltrap" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
