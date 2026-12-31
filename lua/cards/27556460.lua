-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27556460, "Primite Scream", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent would Normal or Special Summons a monster(s), while you control a Normal Monster or a Level 5 or higher \"Primite\" monster, except a Token: Negate the Summon, and if you do, banish that monster(s).",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "primite" }, kind = "monster", levelMin = 5, isNormal = true } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 3,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Standby Phase, if you control a \"Primite\" monster: You can Set this card from your GY, but banish it when it leaves the field.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
