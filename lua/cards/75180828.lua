-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75180828, "Mermail Abyssbalaen", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard 4 other \"Mermail\" monsters to the Graveyard; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 4, filter = { names = { "mermail" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "When you do: Target cards your opponent controls, up to the number of \"Mermail\" monsters in your Graveyard (if possible); this card gains 500 ATK, and if it does, destroy those targets (if any).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { names = { "mermail" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 other face-up Attack Position \"Mermail\" monster; this card gains the following effect this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "mermail" }, kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "At the start of the Damage Step, if this card battles a Defense Position monster" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
