-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12697630, "Artifact Beagalltach", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Set this card from your hand to your Spell & Trap Zone as a Spell Card.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned during your opponent's turn: Destroy up to 2 Set cards you control (min. 1).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { faceUp = false }, n = { min = 1, max = 2 } } })
    end,
  }
end)
