-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29510428, "Imperial Princess Quinquery", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 material from this card, then target 1 Level 5 monster in either GY; Special Summon it to either field.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { kind = "monster", level = 5 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up Level 5 monster you control is destroyed by battle, or leaves the field by an opponent's card effect, while you control this monster: You can add to your hand or Special Summon, 1 Level 5 monster from your Deck.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ kind = "monster", level = 5, faceUp = true }, g.event.card, g)) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
