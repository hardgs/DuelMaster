-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65196094, "Variety Comes Out", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Return 1 face-up Synchro Monster you control to the Extra Deck to select and Special Summon a Tuner monster(s) from your Graveyard, whose total Levels equal the Level of that Synchro Monster. You cannot Synchro Summon the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", isSynchro = true, faceUp = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
