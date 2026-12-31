-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87990236, "Darklord Enchantment", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 \"Darklord\" monster from your hand or face-up field to the GY; take control of 1 face-up monster your opponent controls until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
