-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45002991, "Crusadia Equimax", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can Tribute 1 \"Crusadia\" or \"World Legacy\" monster this card points to, then target 1 face-up card your opponent controls; negate its effects until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "crusadia", "world legacy" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
