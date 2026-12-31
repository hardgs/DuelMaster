-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5506791, "Majespecter Cat - Nekomata", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal or Special Summoned: You can add 1 \"Majespecter\" card from your Deck to your hand during the End Phase of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "majespecter" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Cannot be targeted or destroyed by your opponent's card effects.",
    props = { "cannot_be_targeted" },
  }
end)
