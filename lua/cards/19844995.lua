-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19844995, "Power Filter", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Neither player can Special Summon monsters with 1000 or less ATK.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", atkMax = 1000 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
