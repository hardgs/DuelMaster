-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50643638, "Chanbar, the Flashy Sportsknight", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls lose 400 ATK for each Equip Spell you control.",
    stat = { atk = -400 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "spell" }, t, g) end,
  }
  c:ignition{
    range = { "hand" },
    description = "You can target 1 other card on the field; send 1 Equip Spell from your hand or Deck to the GY, and if you do, destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "deck", "hand" }, filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card is in your GY: You can target 2 face-up cards in your Spell & Trap Zone; destroy them, and if you do, Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { kind = "spelltrap", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
