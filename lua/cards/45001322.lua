-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45001322, "Libromancer Firestarter", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    mandatory = true,
    description = "If this card is Ritual Summoned by using a monster(s) on the field, it cannot be destroyed, or banished, by card effects.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
