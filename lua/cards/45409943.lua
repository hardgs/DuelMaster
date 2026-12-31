-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45409943, "Luce the Dusk's Dark", function(c)
  c:continuous{
    range = { "monster" },
    description = "3 Fiend and/or Fairy monsters in your GY\nMonsters in your leftmost or rightmost Main Monster Zones cannot be destroyed by card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Fiend", kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can target 1 card your opponent controls; send 1 Fiend or Fairy monster from your Deck to the GY, and if you do, destroy that card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Fiend", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If another card(s) you control is destroyed by card effect (except during the Damage Step): You can target 1 card on the field; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
