-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84136000, "The Grave of Enkindling", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You and your opponent each select 1 monster from your respective Graveyards and Special Summon them in Defense Position. Neither monster Special Summoned by this card's effect can change its battle position while it is face-up on the field, except with a card effect.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
