-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18271561, "Chthonian Blast", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "destroyed",
    mandatory = true,
    description = "When a face-up monster you control is destroyed and sent to the Graveyard: Destroy the 1 face-up monster on the field that has the lowest ATK (your choice, if tied), and if you do, inflict damage to both players equal to half of that monster's ATK.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
