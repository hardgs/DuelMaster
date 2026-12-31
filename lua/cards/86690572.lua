-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86690572, "Burgeoning Whirlflame", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Trap Card is activated: Send 1 \"Laval\" monster from your hand to the Graveyard; negate the activation and destroy it.",
    condition = function(g) return (g.chainLink ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "laval" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 3,
    description = "If this card is in the Graveyard: You can banish 2 FIRE monsters from your Graveyard; add this card to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = { attribute = "FIRE", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
