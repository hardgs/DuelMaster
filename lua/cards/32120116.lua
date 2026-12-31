-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32120116, "Enma's Judgment", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "special_summoned",
    description = "When your opponent Special Summons a monster(s): Destroy it, then you can banish 5 Zombie monsters from your GY, and if you do, Special Summon 1 Level 7 or higher Zombie monster from your hand or Deck.",
    condition = function(g) return (g.event.player ~= g.player) and (g.event.card ~= nil and g.event.card.level >= 7) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { race = "Zombie", kind = "monster" }, n = { min = 5, max = 5 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { race = "Zombie", kind = "monster", levelMin = 7 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
