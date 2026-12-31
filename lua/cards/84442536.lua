-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84442536, "Graydle Combat", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell/Trap Card, or monster effect, that targets exactly 1 \"Graydle\" monster you control (and no other cards) is activated: Activate 1 of these effects; \u{25cf} The activated effect becomes \"Destroy that monster\".",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Negate the activation, and if you do, destroy that card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "negate", destroy = true })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
