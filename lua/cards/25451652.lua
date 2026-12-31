-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25451652, "Darklord Morningstar", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "tribute_summoned",
    description = "If this card is Tribute Summoned: You can Special Summon \"Darklord\" monsters from your hand and/or Deck, up to the number of Effect Monsters your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "darklord" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you control another \"Darklord\" monster, your opponent cannot target this card with card effects.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send cards from the top of your Deck to the GY, equal to the number of \"Darklord\" monsters on the field, and if you do, gain 500 LP for each \"Darklord\" card sent to the GY by this effect.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
