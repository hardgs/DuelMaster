-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69973414, "Blackwing - Twin Shadow", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Shuffle 2 of your \"Blackwing\" monsters (1 Tuner and 1 non-Tuner) that are banished and/or in your GY into the Deck/Extra Deck; Special Summon 1 \"Blackwing\" Synchro Monster or \"Black-Winged Dragon\" from your Extra Deck whose Level equals the total Levels of those 2 monsters. (This is treated as a Syn",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "blackwing", "black-winged dragon" }, race = "Dragon", kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
