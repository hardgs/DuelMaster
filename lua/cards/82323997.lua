-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82323997, "Red Nova Dragon/Assault Mode", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a card or effect (Quick Effect): You can banish this card you control until the End Phase; banish cards your opponent controls up to the number of Tuners in your GY.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack: You can banish this card you control until the End Phase; negate the attack, then end the Battle Phase.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed: You can Special Summon 1 \"Red Nova Dragon\" from your GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "red nova dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
