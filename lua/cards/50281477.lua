-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50281477, "Tainted of the Tistina", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card face-up by Tributing 1 face-down monster your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = false }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY, except from the field: You can target 1 \"Tistina\" monster you control; this turn, it can make a second attack during each Battle Phase, also you can only attack with 1 monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "tistina" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
end)
