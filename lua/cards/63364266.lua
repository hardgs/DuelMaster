-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63364266, "Goyo Chaser", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each EARTH Warrior-Type Synchro Monster on the field (other than this card).",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "both", where = "monster", filter = { race = "Warrior", attribute = "EARTH", kind = "monster", isSynchro = true } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can Special Summon that monster to your side of the field, but its ATK becomes halved.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
