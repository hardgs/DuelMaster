-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42741437, "Exosister Mikailis", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with a monster Special Summoned from the GY.",
    props = { "indestructible_battle" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "If you control this card that was Xyz Summoned this turn by using an \"Exosister\" monster as material (Quick Effect): You can target 1 card your opponent controls or in their GY; banish it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 material from this card; add 1 \"Exosister\" Spell/Trap from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "exosister" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
