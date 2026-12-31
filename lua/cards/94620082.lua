-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94620082, "Salamangreat Foxy", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When this card is Normal Summoned: You can excavate the top 3 cards of your Deck, and if you do, you can add 1 excavated \"Salamangreat\" card to your hand, also shuffle the rest into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is in your GY, and a face-up Spell/Trap is on the field: You can discard 1 \"Salamangreat\" card; Special Summon this card, then you can destroy 1 face-up Spell/Trap on the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "salamangreat" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
