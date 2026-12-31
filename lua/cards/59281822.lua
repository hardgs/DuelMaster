-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59281822, "Umbramirage the Elemental Lord", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: Add 1 monster with 1500 or less ATK from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", atkMax = 1500 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
