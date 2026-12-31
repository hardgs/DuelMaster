-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1686814, "Ultimaya Tzolkin", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a Spell/Trap Card(s) is Set on your side of the field (except during the Damage Step): You can Special Summon 1 \"Power Tool\" Synchro Monster or 1 Level 7 or 8 Dragon-Type Synchro Monster from your Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "power tool" }, race = "Dragon", kind = "monster", level = 7, isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Cannot be targeted for attacks or by card effects, while you control another Synchro Monster.",
    props = { "cannot_be_targeted" },
  }
end)
