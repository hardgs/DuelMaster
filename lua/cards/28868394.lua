-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28868394, "Traptrix Vesiculo", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by the effects of \"Hole\" Normal Traps.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "hand" },
    description = "You can send 1 Set Trap you control to the GY; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { kind = "trap", faceUp = false } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If you control no cards in your Spell & Trap Zone: You can banish this card from your GY, then target 1 \"Hole\" Normal Trap in your GY; Set it to your field.",
    condition = function(g) return (#g:monsters(g.player) == 0 and #g:spellTraps(g.player) == 0) end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "hole" }, kind = "trap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
