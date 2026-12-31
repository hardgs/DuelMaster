-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93016201, "Royal Oppression", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Either player can pay 800 Life Points to negate the Special Summon of a monster(s), and/or an effect that Special Summons a monster(s), and destroy those cards.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
