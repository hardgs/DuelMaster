-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79383919, "Evil Eye Retribution", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a Spell/Trap Card is activated, while you control an \"Evil Eye\" monster: Negate the activation, and if you do, destroy it. If \"Evil Eye of Selene\" is in your Spell & Trap Zone, this card's activation and effect cannot be negated.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
