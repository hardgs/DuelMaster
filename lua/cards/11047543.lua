-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11047543, "Psychic Feel Zone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 2 of your removed from play monsters (1 Psychic-Type Tuner and 1 Psychic-Type non-Tuner), return them to the Graveyard, and Special Summon 1 Psychic-Type Synchro Monster from your Extra Deck in face-up Defense Position, whose Level equals the total Levels of the returned monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { race = "Psychic", kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
