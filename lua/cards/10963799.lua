-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10963799, "Barrier Statue of the Torrent", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Neither player can Special Summon monsters, except WATER monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "WATER", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
