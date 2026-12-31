-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40591390, "Destiny HERO - Dreadmaster", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned by \"Clock Tower Prison\": Destroy all monsters you control, except \"Destiny HERO\" monsters, also, after that, you can Special Summon up to 2 \"Destiny HERO\" monsters from your GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "destiny hero" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
