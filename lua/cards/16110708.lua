-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16110708, "Number S38: Titanic Galaxy", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target up to 2 Spells/Traps your opponent controls; attach them to this card as material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 material from this card; until the end of this turn, this card's original ATK becomes 1500, also it can attack directly.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 1500 })
    end,
  }
end)
