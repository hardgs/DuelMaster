-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11163040, "The Kaiju Files", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a \"Kaiju\" monster(s) is Special Summoned from the hand and/or GY, place 1 Kaiju Counter on this card (max. 5).",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Kaiju", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 \"Kaiju\" monster on the field; destroy that monster, then Special Summon 1 \"Kaiju\" monster with a different original name from your Deck to its controller's field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "kaiju" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "kaiju" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can send this card with 3 or more Kaiju Counters to the GY; add 1 \"Kaiju\" Spell/Trap from your Deck to your hand, except \"The Kaiju Files\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "kaiju" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
