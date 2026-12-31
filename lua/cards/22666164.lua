-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22666164, "Commander Covington", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send 1 face-up \"Machina Soldier\", \"Machina Sniper\", and \"Machina Defender\" you control to the GY; Special Summon 1 \"Machina Force\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "machina force" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
