-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46035545, "D/D Savant Nikola", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 \"D/D/D\" monster, then target 1 Level 6 or lower \"D/D\" monster you control; it gains 2000 ATK and DEF until the end of this turn (even if this card leaves the field).",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "d/d/d" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "d/d" }, kind = "monster", levelMax = 6 } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 2000, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in the Pendulum Zone is destroyed: You can target 1 \"D/D/D\" monster you control; return it to the hand, and if you do, place up to 2 face-up \"D/D\" Pendulum Monsters from your Extra Deck in your Pendulum Zones, but they cannot activate their Pendulum Effects this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "d/d/d" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
