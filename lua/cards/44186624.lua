-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44186624, "D/D/D Supreme King Kaiser", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "pendulum_summoned",
    mandatory = true,
    description = "If this card is Pendulum Summoned: All face-up cards your opponent currently controls have their effects negated, until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if this card was Pendulum Summoned this turn: You can target up to 2 cards in your Spell & Trap Zones; destroy them, and if you do, for each destroyed card, this card gains 1 additional attack during each Battle Phase this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "spelltrap", who = "me", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
