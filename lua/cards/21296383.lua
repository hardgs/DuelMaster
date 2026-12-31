-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21296383, "Unibird", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can remove from play this face-up card, and 1 face-up monster you control, to select 1 Synchro Monster in your Graveyard with a Level less than or equal to the combined original Levels of the other 2 monsters. Special Summon that Synchro Monster.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
