-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12986807, "Laval the Greater", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "synchro_summoned",
    mandatory = true,
    description = "When this card is Synchro Summoned: Send 1 card from your hand to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card would be destroyed by a card effect, you can banish 1 \"Laval\" monster from your Graveyard instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "laval" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
