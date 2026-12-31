-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59893882, "Evil HERO Inferno Wing - Backfire", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add 1 \"Dark Fusion\" or 1 card that mentions it from your Deck or GY to your hand, except Fusion Monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "dark fusion" }, isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your \"HERO\" monster destroys an opponent's monster by battle: Inflict 2100 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 2100, who = "opponent" })
    end,
  }
end)
