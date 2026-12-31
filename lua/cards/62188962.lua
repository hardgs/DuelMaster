-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62188962, "Vampire Kingdom", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Zombie-Type monsters gain 500 ATK during damage calculation only.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return kit.matches({ race = "Zombie", kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a card(s) is sent from your opponent's Deck to the Graveyard: Target 1 card on the field; send 1 DARK \"Vampire\" monster from your hand or Deck to the Graveyard, and if you do, destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "deck", "hand" }, filter = { names = { "vampire" }, attribute = "DARK", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
