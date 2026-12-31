-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25773409, "Legendary Jujitsu Master", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this Defense Position card battled a monster, at the end of the Damage Step: Place that monster on the top of the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
