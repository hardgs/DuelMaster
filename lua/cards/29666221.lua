-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29666221, "Orcustrated Attack", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When a monster declares an attack: Tribute 1 \"Orcust\" or \"World Legacy\" monster, then target 1 monster your opponent controls; banish it.",
    condition = function(g) return (g.attack ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "orcust", "world legacy" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
