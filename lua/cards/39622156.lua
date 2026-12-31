-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39622156, "Number 26: Spaceway Octobypass", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the start of the Battle Phase: You can detach 1 material from this card; during this Battle Phase, a player can only attack with 1 monster, and its attack(s) becomes a direct attack.",
    condition = function(g) return (g.phase == "battle" or ("battle" == "main1" and g.phase == "main2")) and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
