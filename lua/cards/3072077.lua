-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3072077, "Return Zombie", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your Standby Phase: You can pay 500 Life Points; add this card from your Graveyard to your hand.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 500 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
