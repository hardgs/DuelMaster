-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99150062, "Naturia Antjaw", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    description = "When your opponent Special Summons a monster(s), you can Special Summon 1 Level 3 or lower \"Naturia\" monster from your Deck.",
    condition = function(g) return (g.event.player ~= g.player) and (g.event.card ~= nil and g.event.card.level <= 3) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "naturia" }, kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
