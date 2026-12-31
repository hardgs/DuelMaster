-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63193536, "Over Capacity", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "special_summoned",
    mandatory = true,
    description = "When your opponent Special Summons a monster: Banish all face-up Level 2 or lower monsters on the field.",
    condition = function(g) return (g.event.player ~= g.player) and (g.event.card ~= nil and g.event.card.level <= 2) end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", levelMax = 2, faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
