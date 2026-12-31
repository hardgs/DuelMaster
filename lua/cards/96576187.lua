-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96576187, "Weiss, Lightsworn Archfiend", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can place 1 other \"Lightsworn\" card from your hand on top of the Deck; Special Summon this card from your hand, then send the top 2 cards of your Deck to the GY.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "mill", who = "me", n = 2 })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the Deck to the GY: You can target 1 \"Lightsworn\" monster in your GY, except \"Weiss, Lightsworn Archfiend\"; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "lightsworn", "weiss, lightsworn archfiend" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
