-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89127526, "Barrier Resonator", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "You can send this card from your hand to the Graveyard, then target 1 Tuner monster you control; this turn, it cannot be destroyed by battle, also you take no battle damage from attacks involving it.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isTuner = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
