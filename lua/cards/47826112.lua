-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47826112, "Poseidra, the Atlantean Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Tribute 3 Level 3 or lower WATER monsters; Special Summon this card from your hand or Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 3, filter = { attribute = "WATER", kind = "monster", levelMax = 3 } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When you do: Return all Spell and Trap Cards on the field to the hand, and if you do, if 3 or more cards are returned to the hand by this effect, all monsters your opponent currently controls lose 300 ATK for each.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -300, dur = "end_turn" })
    end,
  }
end)
