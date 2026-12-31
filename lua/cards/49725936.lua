-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49725936, "Triple Burst Dragon", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "damage_step",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Damage Step, when a Spell/Trap Card, or monster effect, is activated (Quick Effect): You can negate the activation.",
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props = { "piercing" },
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    description = "During your Main Phase, except the turn this card was Special Summoned: You can Tribute this card, then target 1 Link-2 or lower monster in your GY; Special Summon it, then you can Special Summon 1 Level 4 or lower Dragon monster from your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dragon", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
