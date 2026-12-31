-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64697431, "Hey, Trunade!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Return all Set Spells and Traps on the field to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = false }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
