-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9453320, "Abysstrite, the Atlantean Spirit", function(c)
  c:continuous{
    range = { "monster" },
    description = "WATER monsters you control gain 300 ATK/DEF for each material attached to this card.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ attribute = "WATER", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    description = "If this card is Xyz Summoned: You can target 1 Level 7 or lower Fish, Sea Serpent, or Aqua monster in your GY; Special Summon it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Sea Serpent", kind = "monster", levelMax = 7 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 material from this card; Set 1 \"Abyss-\" Trap from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "abyss-" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
