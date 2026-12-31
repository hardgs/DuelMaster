-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24861088, "Chronomaly Nebra Disk", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When this card is Normal Summoned: You can add 1 \"Chronomaly\" card from your Deck to your hand, except \"Chronomaly Nebra Disk\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "chronomaly" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is in the Graveyard and all monsters you control are \"Chronomaly\" monsters (min. 1): You can Special Summon this card in Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
end)
