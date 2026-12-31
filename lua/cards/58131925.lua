-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58131925, "Blackwing - Damascus the Polar Night", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "You can discard this card to target 1 \"Blackwing\" monster you control; it gains 500 ATK until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "blackwing" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
