-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69042950, "Crashbug Road", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Each player can Special Summon 1 monster from their hand with the same Level as 1 face-up Level 4 or lower monster they control.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", levelMax = 4, faceUp = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
