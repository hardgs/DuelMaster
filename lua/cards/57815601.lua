-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57815601, "Ritual Beast Ambush", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 of your \"Ritual Beast Tamer\" monsters and 1 of your \"Spiritual Beast\" monsters that are banished and/or in your Graveyard; Special Summon them in Defense Position. After this card is activated, you cannot Special Summon monsters, except \"Ritual Beast\" monsters, for the rest of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "ritual beast tamer", "spiritual beast" }, race = "Beast", kind = "monster", isRitual = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
