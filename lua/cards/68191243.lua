-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68191243, "Mustering of the Dark Scorpions", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control a face-up \"Don Zaloog\": You can Special Summon any number of \"Dark Scorpion\" monsters from your hand, but only 1 copy of each.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "dark scorpion" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
