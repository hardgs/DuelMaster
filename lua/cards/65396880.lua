-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65396880, "Huge Revolution", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "This card can only be activated during your Main Phase when \"People Running About\", \"Oppressed People\", and \"United Resistance\" are face-up on your side of the field. Send all cards in your opponent's hand to the Graveyard and destroy all cards your opponent controls on the field.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
