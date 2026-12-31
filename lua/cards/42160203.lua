-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42160203, "Supreme King Dragon Dark Rebellion", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, before damage calculation, if this card battles an opponent's monster: You can detach 1 material from this card; until the end of this turn, change the ATK of that face-up opponent's monster to 0, and if you do, this card gains ATK equal to the original ATK of that opponent's monster.",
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
    speed = 2,
    description = "During the Battle Phase (Quick Effect): You can return this card to the Extra Deck; Special Summon up to 2 face-up \"Supreme King Dragon\" and/or \"Supreme King Gate\" Pendulum Monsters from your Extra Deck in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "supreme king dragon", "supreme king gate" }, race = "Dragon", kind = "monster", faceUp = true }, n = { min = 2, max = 2 } }, pos = "defense" })
    end,
  }
end)
