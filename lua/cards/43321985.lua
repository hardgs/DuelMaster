-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43321985, "Ancient Fairy Life Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned: You can draw 1 card, or if \"World of Spirits\" is on the field, add 1 LIGHT monster (Beast, Plant, or Fairy) or 1 \"Eternal Sunshine\" from your Deck to your hand instead.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "eternal sunshine" }, race = "Beast", attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
