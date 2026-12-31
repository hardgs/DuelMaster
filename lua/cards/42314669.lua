-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42314669, "Soundproofed", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can only be activated at the start of Main Phase 1, and only if you control no face-up Synchro Monsters. Neither player can Special Summon a Synchro Monster until your opponent's next End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
