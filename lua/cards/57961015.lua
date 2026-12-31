-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57961015, "Number 96: Dark Manipulator", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 material from this card; this card gains ATK equal to the total original ATK of all monsters your opponent currently controls.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect (Quick Effect): You can send this card with material to the GY; Special Summon \"Umbral Horror\" and/or \"Malicevorous\" monsters from your GY up to the number of materials this card had.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "umbral horror", "malicevorous" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
