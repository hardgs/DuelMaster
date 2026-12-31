-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32785578, "Farewelcome Labrynth", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "When a monster declares an attack, while you control a Fiend monster: Target 1 card on the field; negate the attack, and if you do, destroy that targeted card, then, you can Set 1 non-\"Labrynth\" Normal Trap from your hand or Deck.",
    condition = function(g) return (g.attack ~= nil) and #kit.candidates({ t = "cards", who = "me", where = "field", filter = { race = "Fiend", kind = "monster" } }, g) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = { names = { "labrynth" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
