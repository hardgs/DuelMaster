-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26329679, "Constellar Omega", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can detach 1 material from this card; \"Constellar\" monsters you currently control are unaffected by Spell/Trap effects this turn.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
