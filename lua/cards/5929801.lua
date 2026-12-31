-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5929801, "Raidraptor - Fuzzy Lanius", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Raidraptor\" monster other than \"Raidraptor - Fuzzy Lanius\": You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the Graveyard: You can add 1 \"Raidraptor - Fuzzy Lanius\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "raidraptor - fuzzy lanius" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
