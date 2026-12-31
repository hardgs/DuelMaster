-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71083002, "Tachyon Spiral of Destruction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Tachyon Spiral of Destruction\" once per turn); \u{25cf} If you control a \"Galaxy\" Xyz Monster: Destroy all face-up cards your opponent controls whose effects are negated.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 \"Tachyon\" card in your GY, except \"Tachyon Spiral of Destruction\"; add ", "Target 1 Dragon \"Number\" monster in your GY; Special Summon it in Defense Positi" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "grave", who = "me", filter = { names = { "tachyon", "tachyon spiral of destruction" } } } })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "cards", n = { min = 1, max = 99, all = true } }, pos = "defense" })
      end
    end,
  }
end)
