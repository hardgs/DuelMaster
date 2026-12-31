-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42431833, "Spright Gamma Burst", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All Level/Rank/Link 2 monsters currently on the field gain 1400 ATK/DEF until the end of this turn.",
    stat = { atk = 1400, def = 1400 },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", isLink = true }, t, g) end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your Main Phase: You can banish this card from your GY, then target 1 Level/Rank/Link 2 monster you control; it gains 1400 ATK until the end of your opponent's turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1400, dur = "end_turn" })
    end,
  }
end)
