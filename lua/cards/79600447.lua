-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79600447, "Mementotlan Cranium Burst", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "While you control a \"Memento\" monster, your opponent's monsters that can attack must attack the \"Memento\" monster you control with the highest ATK (their choice, if tied). When your opponent activates a monster effect on the field (except during the Damage Step): You can target 1 \"Mementoal Tecuhtli",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "mementoal tecuhtlica - combined creation" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
