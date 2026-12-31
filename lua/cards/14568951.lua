-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14568951, "Blue Dragon Ninja", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 \"Ninja\" monster and 1 \"Ninjitsu Art\" card to target 1 face-up monster your opponent controls; this turn, that monster's effects are negated, also that monster cannot attack.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "ninja", "ninjitsu art" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
