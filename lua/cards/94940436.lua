-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94940436, "Magnet Circle LV2", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon 1 Level 2 or lower Machine-Type monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Machine", kind = "monster", levelMax = 2 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
