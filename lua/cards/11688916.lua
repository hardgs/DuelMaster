-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11688916, "Solfachord Primoa", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "When you Pendulum Summon: You can target 1 \"Solfachord\" card in your Pendulum Zone; return it to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "solfachord" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can add 1 \"Solfachord\" card from your Deck to your hand, except \"Solfachord Primoa\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "solfachord" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
