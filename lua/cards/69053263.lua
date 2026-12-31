-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69053263, "Black Rose Garden", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Rose Dragon\" monster from your Deck or GY to your hand. All face-up monsters on the field become Plant monsters.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "rose dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed: Inflict 100 damage to your opponent for each Plant monster in your GY and banishment, then if this card was destroyed by the effect of \"Black Rose Dragon\", inflict 2400 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 100, who = "opponent" })
      kit.op(g, { op = "damage", n = 2400, who = "opponent" })
    end,
  }
end)
