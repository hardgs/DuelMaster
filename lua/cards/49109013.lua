-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49109013, "Doomstar Ulka", function(c)
  c:ignition{
    range = { "hand", "grave", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When exactly 1 monster you control (and no other monsters) leaves the field by an opponent's card effect (except during the Damage Step): You can banish this card from your hand or GY; if that monster is in the GY or banished face-up, Special Summon it, otherwise, Special Summon this banished card.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can make this card gain 1500 ATK until the end of the next turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1500, dur = "end_turn" })
    end,
  }
end)
