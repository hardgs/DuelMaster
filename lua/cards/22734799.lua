-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22734799, "Summoner of the Sacred Beasts", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; discard 1 card, and if you do, Special Summon 1 \"Sacred Beast\" monster from your hand in Defense Position, except a Level 8 monster.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "sacred beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 card; Special Summon 1 \"Sacred Beast\" monster from your hand or GY in Defense Position, except a Level 8 monster or the discarded card.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "sacred beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; Special Summon 1 \"Sacred Beast\" monster from your GY in Defense Position, except a Level 8 monster.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "sacred beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
