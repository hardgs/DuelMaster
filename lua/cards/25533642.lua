-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25533642, "Altergeist Meluseek", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack directly.",
    props = { "direct_attack" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card inflicts battle damage to your opponent: You can target 1 card your opponent controls; send it to the GY.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the field to the GY: You can add 1 \"Altergeist\" monster from your Deck to your hand, except \"Altergeist Meluseek\".",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "altergeist" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
