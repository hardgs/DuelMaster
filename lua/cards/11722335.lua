-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11722335, "Worm Xex", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned, you can send 1 Reptile-Type \"Worm\" monster from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "worm" }, race = "Reptile", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If you control a face-up \"Worm Yagan\", this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
