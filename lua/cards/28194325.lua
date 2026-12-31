-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28194325, "Heroic Challenger - Clasp Sword", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned by the effect of a \"Heroic Challenger\" monster: You can add 1 \"Heroic Challenger\" monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "heroic challenger" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
