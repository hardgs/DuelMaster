-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7161742, "Predaplant Cordyceps", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your Standby Phase: You can banish this card from your Graveyard, then target 2 Level 4 or lower \"Predaplant\" monsters in your Graveyard; Special Summon them, also, for the rest of this turn, you cannot Special Summon monsters, except Fusion Monsters, nor Normal Summon/Set any monsters.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "predaplant" }, kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
