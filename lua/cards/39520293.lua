-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39520293, "Junk Mail", function(c)
  c:continuous{
    range = { "monster" },
    description = "A Synchro Monster that used this card as material cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", isSynchro = true }, t, g) end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your GY, except the turn it was sent there, and you control a Synchro Monster with \"Warrior\", \"Synchron\", or \"Stardust\" in its original name: You can Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "warrior" }, race = "Warrior", kind = "monster", isSynchro = true } }, g) > 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
