-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1269512, "Full Armored Utopic Ray Lancer", function(c)
  c:continuous{
    range = { "monster" },
    description = "(Transfer its materials to this card.) Monsters your opponent controls lose 500 ATK.",
    stat = { atk = -500 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the start of the Battle Phase: You can negate the effects of all Attack Position monsters your opponent currently controls.",
    condition = function(g) return (g.phase == "battle" or ("battle" == "main1" and g.phase == "main2")) and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this attacking card destroys an opponent's monster by battle: You can detach 1 material from this card; it can make a second attack in a row.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
end)
