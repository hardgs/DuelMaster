-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21200905, "Aromaseraphy Jasmine", function(c)
  c:continuous{
    range = { "monster" },
    description = "If your LP are higher than your opponent's, this card and any Plant monsters it points to cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ race = "Plant", kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 monster this card points to; Special Summon 1 Plant monster from your Deck in Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Plant", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you gain LP: Add 1 Plant monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Plant", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
