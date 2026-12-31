-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64025981, "Primal Dragon, the Primordial", function(c)
  c:ignition{
    range = { "grave", "banished" },
    description = "You can banish 1 Dragon monster from your GY; this card gains ATK/DEF equal to that banished monster's ATK until the end of the next turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Dragon", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is Tributed: You can target 1 monster you control; it can make a second attack during each Battle Phase this turn.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
end)
