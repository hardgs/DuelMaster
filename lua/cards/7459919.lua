-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7459919, "Blackwing - Zonda the Dusk", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can target 1 monster on the field; return it to the hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "You can banish this card from your GY; Special Summon 1 Level 5 or higher \"Blackwing\" monster from your hand or Deck, then take damage equal to its ATK.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "blackwing" }, kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
