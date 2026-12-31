-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12678870, "Ritual Beast Ulti-Pettlephin", function(c)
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
