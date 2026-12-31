-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81260679, "Ohime the Manifested Mikanko", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, also your opponent takes any battle damage you would have taken from battles involving this card.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "hand" },
    description = "You can reveal this card in your hand; add 1 \"Mikanko\" card from your Deck to your hand, except \"Ohime the Manifested Mikanko\", then discard 1 card.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mikanko" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "You can target 1 Equip Spell in your GY; equip it to 1 appropriate monster on the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "spell" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
