-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76459806, "Volcanic Rocket", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Summoned: You can add 1 \"Blaze Accelerator\" card from your Deck or Graveyard to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "blaze accelerator" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
