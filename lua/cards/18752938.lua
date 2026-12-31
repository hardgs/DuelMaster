-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18752938, "Seed of Deception", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Special Summon 1 Level 2 or lower Plant-Type monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Plant", kind = "monster", levelMax = 2 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
