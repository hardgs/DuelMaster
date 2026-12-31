-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65124425, "Vessel for the Dragon Cycle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 Wyrm monster from your Deck to the GY, then, if you control a face-up non-Effect Monster, you can add from your Deck to your hand 1 \"Tenyi\" monster with a different name from the monster sent to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Wyrm", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
