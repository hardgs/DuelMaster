-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24839398, "Trap Gatherer", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "The equipped monster gains 400 ATK for each Trap in your GY. After damage calculation, if the equipped monster destroyed an opponent's monster by battle or inflicted battle damage to your opponent: You can send this card to the GY; Set 1 Trap from your GY. If a face-up Trap(s) you control would be d",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "grave", filter = { kind = "trap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
