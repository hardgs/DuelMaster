-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48063985, "Ritual Beast Ulti-Cannahawk", function(c)
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(You do not use \"Polymerization\".) Once per turn: You can target 2 of your banished \"Ritual Beast\" cards; return them to the Graveyard, and if you do, add 1 \"Ritual Beast\" card from your Deck to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "ritual beast" }, race = "Beast", isRitual = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ritual beast" }, race = "Beast", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "banished" },
    speed = 2,
    description = "You can return this card you control to the Extra Deck, then target 2 of your banished monsters (1 \"Ritual Beast Tamer\" monster and 1 \"Spiritual Beast\" monster); Special Summon them in Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "ritual beast tamer", "spiritual beast" }, race = "Beast", kind = "monster", isRitual = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
