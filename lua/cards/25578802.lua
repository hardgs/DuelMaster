-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25578802, "Two-Man Cell Battle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During each player's End Phase, the turn player can Special Summon 1 Level 4 Normal Monster from their hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", level = 4, isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
