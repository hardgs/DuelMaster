-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19221310, "Odd-Eyes Saber Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this card is in your hand: You can Tribute 1 LIGHT monster; send 1 \"Odd-Eyes Dragon\" from your hand, Deck, or your side of the field to the Graveyard, and if you do, Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "LIGHT", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card destroys a monster by battle and sends it to the Graveyard: You can destroy 1 monster your opponent controls.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
