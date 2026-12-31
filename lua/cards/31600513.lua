-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31600513, "Praying Mantis", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an opponent's monster declares an attack: You can send 1 card from your Spell & Trap Zone to the GY; return that opponent's monster to the hand.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your Standby Phase: You can Special Summon 1 \"Baby Mantis Token\" (Insect/WIND/Level 1/ATK 500/DEF 500).",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Baby Mantis", atk = 0, def = 0, level = 1, attribute = "WIND" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your GY; Special Summon 1 \"Baby Mantis Token\".",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Baby Mantis", atk = 0, def = 0, level = 1 })
    end,
  }
end)
