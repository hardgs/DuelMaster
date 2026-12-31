-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1802450, "Sealing Ceremony of Mokuton", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can Tribute 1 face-up EARTH monster to select up to 2 cards in the opponent's Graveyard, and remove them from play.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "opponent", where = "grave", filter = { attribute = "EARTH", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
