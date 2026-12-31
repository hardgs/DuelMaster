-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16893370, "Dreaming Reality of Nemleria, Realized", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this card is in your hand: You can target 1 monster you control; place it on the bottom of the Deck, and if you do, Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can activate 1 of these effects; \u{25cf} Add 1 \"Dreaming Nemleria\" from your Deck to your face-up Extra Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Change 1 other face-up monster on the field to face-down Defense Position." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true, excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
      end
    end,
  }
end)
