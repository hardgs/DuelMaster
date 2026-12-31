-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96553688, "Phoenixian Seed", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send this face-up card to the Graveyard to Special Summon 1 \"Phoenixian Cluster Amaryllis\" from your hand.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "phoenixian cluster amaryllis" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
