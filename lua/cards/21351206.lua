-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21351206, "Infernoble Knight Ogier", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this card is an Equip Card, the equipped monster cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can send 1 \"Noble Arms\" card, or 1 FIRE Warrior monster except \"Infernoble Knight Ogier\", from your Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card is in your GY: You can target 1 Warrior monster you control; equip this card to that monster you control.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Warrior", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
