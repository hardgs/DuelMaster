-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17663375, "Ancient Gear Wyvern", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Ancient Gear\" card from your Deck to your hand, except \"Ancient Gear Wyvern\", also you cannot Set cards for the rest of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ancient gear" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
