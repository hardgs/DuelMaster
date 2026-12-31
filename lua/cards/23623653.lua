-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23623653, "Spiritual Beast Tamer Lara", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card; immediately after this effect resolves, Normal Summon 1 \"Ritual Beast\" monster from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Ritual Beast\" card(s) you control would be destroyed by battle or card effect, you can banish this card from your field or GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can Special Summon 1 \"Ritual Beast\" monster from your Deck, except \"Spiritual Beast Tamer Lara\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ritual beast" }, race = "Beast", kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
