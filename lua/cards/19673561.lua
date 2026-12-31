-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19673561, "Witchcrafter Scroll", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your Spellcaster monster destroys a monster by battle: You can draw 1 card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "If a \"Witchcrafter\" monster you control would discard to activate an effect, you", "During your End Phase, if you control a \"Witchcrafter\" monster, while this card " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
