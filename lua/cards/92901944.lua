-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92901944, "Scrap Searcher", function(c)
  c:ignition{
    range = { "grave" },
    description = "When a \"Scrap\" monster you control, except \"Scrap Searcher\", is destroyed and sent to the Graveyard while this card is in the Graveyard, you can Special Summon this card from your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "When this card is Special Summoned, destroy all face-up monsters you control, except \"Scrap\" monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
