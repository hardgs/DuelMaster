-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18300894, "Silk Bomb Moth", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have 2 or more WIND monsters in your GY and this card is in your hand: You can Special Summon this card, and if you do, shuffle 1 WIND monster from your GY into the Deck.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "WIND", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can reveal the top card of your opponent's Deck, and apply the appropriate effect based on its card type.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Monster: Place it in your opponent's Spell & Trap Zone as a face-up Continuous S", "Spell/Trap: Banish it." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
