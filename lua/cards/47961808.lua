-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47961808, "Barrier Statue of the Inferno", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Neither player can Special Summon monsters, except FIRE monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "FIRE", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
