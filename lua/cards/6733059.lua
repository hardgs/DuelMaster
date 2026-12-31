-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6733059, "Skull Lair", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Remove from play any number of Monster Cards in your Graveyard to destroy 1 face-up monster on the field whose Level is equal to the number of the cards you removed from play.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
