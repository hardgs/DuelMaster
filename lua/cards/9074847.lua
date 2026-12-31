-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9074847, "Major Riot", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "You can activate this card when 1 or more of your monsters are returned from the field to your hand by your opponent's effect. Return all Monster Cards on the field to your respective hands. Both you and your opponent then Special Summon from your hand the same number of Monster Cards on the field i",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
