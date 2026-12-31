-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71620241, "Advanced Crystal Beast Sapphire Pegasus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Summoned: You can place 1 of your \"Advanced Crystal Beast\" monsters that is banished, or in your hand, Deck, or GY, face-up in your Spell & Trap Zone as a Continuous Spell.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "placeSpell", sel = { t = "search", who = "me", where = { "hand", "deck", "grave" }, filter = { names = { "advanced crystal beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
