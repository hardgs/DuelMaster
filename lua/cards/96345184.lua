-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96345184, "Infinity of the Sacred Beasts - Raviel, Lord of Phantasms", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; add 1 \"Sacred Beast\" monster from your Deck to your hand except \"Infinity of the Sacred Beasts - Raviel, Lord of Phantasms\", then discard 1 card.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "sacred beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can Tribute 2 other \"Sacred Beast\" monsters; destroy as many monsters your opponent controls as possible, and if you do, this card gains 1000 ATK for each card destroyed.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 2, filter = { names = { "sacred beast" }, race = "Beast", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
