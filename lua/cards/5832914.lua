-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5832914, "Toon Briefcase", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "summoned",
    mandatory = true,
    description = "When your opponent Summons a monster(s) while you control a Toon monster: Shuffle that monster(s) into the Deck.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
