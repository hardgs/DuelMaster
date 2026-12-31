-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78355370, "Kuribohrn", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "At the end of the Battle Phase: You can discard this card, then target 1 monster in your GY that was destroyed by battle and sent there this turn; Special Summon it.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack: You can banish this card from your GY, then target any number of \"Kuriboh\" monsters in your GY; Special Summon them.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "grave", who = "me", filter = { names = { "kuriboh" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
