-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48891960, "Dragunity Knight - Ascalon", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 \"Dragunity\" monster from your GY, then target 1 monster your opponent controls; banish it.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "dragunity" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Synchro Summoned card in its owner's control is destroyed by an opponent's card: You can Special Summon 1 \"Dragunity\" Synchro Monster with 3000 or less ATK from your Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "dragunity" }, kind = "monster", atkMax = 3000, isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
