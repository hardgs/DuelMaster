-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69718652, "Ritual Beast Ulti-Nochiudrago", function(c)
  c:quick{
    range = { "banished" },
    speed = 2,
    description = "You can return this card to the Extra Deck, then target 1 of your banished \"Ritual Beast\" monsters; Special Summon it, but it cannot attack directly.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "ritual beast" }, race = "Beast", kind = "monster", isRitual = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
