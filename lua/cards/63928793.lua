-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63928793, "Diabellze, Heiress of the Winter Raven's Forest", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can place any number of monsters you control face-up in their owners' Spell & Trap Zones as Continuous Spells, then you can return cards from the field to the hand, up to the number of Spells/Traps you control.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
