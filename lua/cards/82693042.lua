-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82693042, "Sphere of Chaos", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Tribute Summoned, you can add 1 Level 3 monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", level = 3 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
