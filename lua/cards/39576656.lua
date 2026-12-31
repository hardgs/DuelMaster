-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39576656, "Kewl Tune Crackle", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned: You can look at your opponent's Extra Deck, and if you do, banish (face-up) 1 card from it (until the End Phase), then you can make this card gain ATK equal to that monster's ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Synchro Summoned card is sent to the GY: You can Special Summon this card, then you can apply this effect.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Look at your opponent's Extra Deck and banish (face-up) 2 cards from it until th" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
