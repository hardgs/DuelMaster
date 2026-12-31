-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21044178, "Abyss Dweller", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this card has a material attached that was originally WATER, all WATER monsters you control gain 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ attribute = "WATER", kind = "monster" }, t, g) end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can detach 1 material from this card; your opponent cannot activate any card effects in their GY this turn.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
