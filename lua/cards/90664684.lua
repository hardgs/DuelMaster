-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90664684, "Ryu-Ge End", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Your opponent cannot target \"Ryu-Ge\" monsters you control with card effects. If a \"Ryu-Ge\" Pendulum Monster is in your field or face-up Extra Deck: You can shuffle 2 \"Ryu-Ge\" monsters from your hand, GY, and/or banishment into the Main Deck, then target 1 monster on the field; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "destroyed",
    description = "If this card is destroyed: You can Set 1 non-Continuous \"Ryu-Ge\" Trap from your Deck, GY, or banishment.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ryu-ge" }, kind = "trap", isContinuous = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
