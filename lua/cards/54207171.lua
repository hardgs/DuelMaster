-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54207171, "Mementotlan Akihiron", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can activate this effect; this turn, Level 9 or higher \"Memento\" monsters can attack directly.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by card effect: You can target 1 of your other \"Memento\" cards that is banished or in your GY; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "memento" }, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Memento\" monster(s) in your hand and/or face-up field is destroyed by battle or card effect, while this card is in your GY: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
