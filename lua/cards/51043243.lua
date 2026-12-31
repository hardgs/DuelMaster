-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51043243, "Worm Cartaros", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Add 1 Level 4 or lower Reptile-Type \"Worm\" monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "worm" }, race = "Reptile", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
