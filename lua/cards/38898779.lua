-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38898779, "Colossal Fighter/Assault Mode", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned, you can send up to 2 Warrior-Type monsters from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Warrior", kind = "monster" }, n = { min = 1, max = 2 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "All monsters your opponent controls lose 100 ATK for every Warrior-Type monster in your Graveyard.",
    stat = { atk = -100 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ race = "Warrior", kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "grave" },
    description = "When this card on the field is destroyed, you can Special Summon 1 \"Colossal Fighter\" from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "colossal fighter" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
