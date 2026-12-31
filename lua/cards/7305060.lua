-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7305060, "Amorphage Greed", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "While you control an \"Amorphage\" monster, neither player can activate Trap Cards or their effects, except for \"Amorphage\" cards.",
    props = { "negate_traps" },
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase, Tribute 1 monster or destroy this card.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = { "special_summoned", "flipped" },
    description = "If this card is Pendulum Summoned or flipped face-up, neither player can Special Summon monsters from the Extra Deck while this card is face-up on the field, except \"Amorphage\" monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "amorphage" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
