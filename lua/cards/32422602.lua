-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32422602, "Ancient Warriors - Ingenious Zhuge Kong", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is added from the Deck to your hand by the effect of an \"Ancient Warriors\" card: You can Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a Spell/Trap Card is activated (Quick Effect): You can send 1 face-up \"Ancient Warriors\" Continuous Spell/Trap you control to the GY; negate the activation.",
    condition = function(g) return (g.chainLink ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "ancient warriors" }, kind = "spelltrap", isContinuous = true, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster effect is activated while you control \"Ancient Warriors - Virtuous Liu Xuan\" (Quick Effect): You can send 1 face-up \"Ancient Warriors\" Continuous Spell/Trap you control to the GY; negate the activation.",
    condition = function(g) return (g.chainLink ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "ancient warriors" }, kind = "spelltrap", isContinuous = true, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
