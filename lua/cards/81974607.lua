-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81974607, "Cipher Wing", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a \"Cipher\" monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; increase the Levels of all \"Cipher\" monsters you control by 4 until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "cipher" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, delta = 4, dur = "end_turn" })
    end,
  }
end)
