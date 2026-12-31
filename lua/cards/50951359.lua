-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50951359, "Tuner Capture", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when your opponent Synchro Summons a monster. Special Summon 1 Tuner Monster used for that Synchro Summon from their Graveyard to your side of the field.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
