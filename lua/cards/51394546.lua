-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51394546, "Cemetary Bomb", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Inflict 100 damage to your opponent for each card in their Graveyard.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 100, who = "opponent" })
    end,
  }
end)
