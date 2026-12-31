-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23219323, "Junk Warrior/Assault Mode", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by your opponent's activated monster effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed: You can target 1 \"Junk Warrior\" in your GY; return it to the Extra Deck, then you can Special Summon it (this is treated as a Synchro Summon).",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "junk warrior" }, race = "Warrior" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
