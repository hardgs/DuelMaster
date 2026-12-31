-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20358953, "Shark Cruiser", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "If this face-up card you control is destroyed by your opponent's card effect, you can Special Summon up to 2 Level 4 or lower WATER monsters from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "WATER", kind = "monster", levelMax = 4 }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
