-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88477149, "Twin Pillars of Ice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 2 \"Ice Pillar Tokens\" (Aqua/WATER/Level 4/ATK 1900/DEF 1200) in Defense Position, also you cannot Special Summon from the Extra Deck for the rest of this turn after this card resolves.",
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Ice Pillar Tokens", atk = 0, def = 0, level = 4, attribute = "WATER", pos = "defense" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can banish this card from your GY; immediately after this effect resolves, Normal Summon 1 WATER monster.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
