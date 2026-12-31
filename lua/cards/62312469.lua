-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62312469, "Dark Doriado", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All EARTH, WATER, FIRE, and WIND monsters you control gain 200 ATK/DEF for every different Attribute among the monsters you control.",
    stat = { atk = 200, def = 200 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ attribute = "EARTH", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can choose 4 monsters from your Deck (1 EARTH, 1 WATER, 1 FIRE, and 1 WIND), then place them on top of the Deck in any order.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
