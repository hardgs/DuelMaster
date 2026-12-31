-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15449853, "The Sanctum of Parshath", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "This card's name becomes \"The Sanctuary in the Sky\" while on the field or in the GY. Fairy monsters on the field gain 300 ATK/DEF. Set Spells/Traps cannot be targeted by, or destroyed by, card effects.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return kit.matches({ names = { "the sanctuary in the sky" }, race = "Fairy", kind = "spelltrap", faceUp = false }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target a total of 3 Fairy monsters and/or Counter Traps with different names in your GY; place them on top of your Deck in any order.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Fairy", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
