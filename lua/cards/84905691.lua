-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84905691, "Naturia Horneedle", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    description = "When your opponent Special Summons a monster, you can Tribute 1 face-up \"Naturia\" monster you control, except this card, to destroy the Special Summoned monster.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "naturia" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
