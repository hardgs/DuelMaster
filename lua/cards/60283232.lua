-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60283232, "Wheel Synchron", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, you can: Immediately after this effect resolves, Normal Summon 1 Level 4 or lower monster, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Synchro Monsters.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your GY, then target 1 Synchro Monster you control; reduce its Level by up to 4.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
