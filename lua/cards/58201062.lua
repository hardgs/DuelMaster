-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58201062, "Spectral, Dragon Ruler of Flickers", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can discard this card and 1 Dragon or LIGHT monster; add 2 \"Dragon Ruler\" monsters from your Deck to your hand, except \"Spectral, Dragon Ruler of Flickers\".",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dragon ruler" }, race = "Dragon", kind = "monster" }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish from your GY, this card and 1 Dragon or LIGHT monster, then target 1 \"Chasma, Dragon Ruler of Auroras\" in your GY; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "chasma, dragon ruler of auroras" }, race = "Dragon" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
