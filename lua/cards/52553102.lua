-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52553102, "Jurrac Astero", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "If this card is Synchro Summoned: You can Set 1 \"Jurrac\" Spell/Trap from your Deck or GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "jurrac" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent would Special Summon a monster(s) (Quick Effect): You can banish 2 Dinosaur monsters from your GY; negate the Summon, and if you do, destroy that monster(s).",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = { race = "Dinosaur", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "During your opponent's turn (Quick Effect): You can banish 2 \"Jurrac\" monsters from your GY, including this card; Special Summon 1 \"Jurrac Meteor\" from your Extra Deck (this is treated as a Synchro Summon).",
    condition = function(g) return (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = { names = { "jurrac" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "jurrac meteor" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
