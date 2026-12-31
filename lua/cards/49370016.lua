-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49370016, "P.U.N.K. JAM Extreme Session", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 \"P.U.N.K.\" card from your GY; Special Summon 1 \"P.U.N.K.\" monster from your hand. If a Psychic monster you control paid LP to activate its effect: You can draw 1 card. You can use this effect of \"P.U.N.K. JAM Extreme Session\" up to twice per turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
