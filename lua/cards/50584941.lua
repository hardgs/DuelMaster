-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50584941, "Red Supremacy", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Banish 1 \"Red Dragon Archfiend\" Synchro Monster from your Graveyard, then target 1 \"Red Dragon Archfiend\" Synchro Monster you control; its name becomes the banished monster's original name, and replace its effects with the banished monster's original effects.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "red dragon archfiend" }, race = "Dragon", kind = "monster", isSynchro = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "red dragon archfiend" }, race = "Dragon", kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
