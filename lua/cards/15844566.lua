-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15844566, "Powercode Talker", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 face-up monster on the field; negate that target's effects until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if this card battles an opponent's monster, during damage calculation (Quick Effect): You can Tribute 1 monster this card points to; this card's ATK becomes double its original ATK during that damage calculation only.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "permanent" })
    end,
  }
end)
