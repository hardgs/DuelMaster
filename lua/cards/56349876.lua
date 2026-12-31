-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56349876, "Power Patron Portal Plugging -Sword of Mutual Destruction-", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Discard 1 \"Power Patron\" card; place 1 \"Power Patron\" Pendulum Monster from your Extra Deck in your Pendulum Zone, then if it is a Fusion Monster, you can place 1 \"Power Patron\" Pendulum Monster from your Deck in your Pendulum Zone. If you control a \"Power Patron\" monster: You can banish this card f",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "power patron" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1500, dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
