-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55705473, "Baobaboon", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can draw 1 card, then place 1 card from your hand on either the top or bottom of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle or card effect: You can Special Summon any number of \"Baobaboon\" from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "baobaboon" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
