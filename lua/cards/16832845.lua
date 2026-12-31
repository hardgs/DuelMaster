-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16832845, "Final Geas", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a monster(s) with an original Level of 7 or higher is sent from each player's field to the Graveyard this turn: Banish as many monsters from the Graveyards as possible, then you can Special Summon the 1 highest-Level Spellcaster-Type monster among those banished monsters to your field (your choic",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
