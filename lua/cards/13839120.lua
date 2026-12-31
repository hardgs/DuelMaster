-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13839120, "Yellow Gadget", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned: You can add 1 \"Green Gadget\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "green gadget" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
