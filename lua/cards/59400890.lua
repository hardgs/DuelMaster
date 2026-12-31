-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59400890, "Dark Magician of Destruction", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add 1 \"Dark Magician\" or 1 card that mentions it from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dark magician" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
