-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35195612, "Dust Knight", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Send 1 EARTH monster from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
