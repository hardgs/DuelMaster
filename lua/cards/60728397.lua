-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60728397, "Venom Shot", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate only while you control a face-up \"Venom\" monster, \"Vennominaga the Deity of Poisonous Snakes\", or \"Vennominon the King of Poisonous Snakes\". Send 1 Reptile-Type monster from your Deck to the Graveyard and place 2 Venom Counters on 1 face-up monster your opponent controls.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "venom" }, kind = "monster" } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Reptile", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "counter", mode = "add", kind = "Venom", n = 2, sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
