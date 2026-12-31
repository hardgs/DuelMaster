-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72287557, "Chthonian Polymer", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when your opponent Fusion Summons a Fusion Monster. Tribute 1 monster to take control of that Fusion Monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
