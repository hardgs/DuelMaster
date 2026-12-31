-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28927782, "Dragunity Legion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects, but you cannot Special Summon monsters for the rest of this turn, except \"Dragunity\" monsters.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 \"Dragunity\" Monster Card in your Spell & Trap Zone; Special Summon it i", "Target 1 \"Dragunity\" monster you control; equip that target with 1 \"Dragunity\" m" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "cards", n = { min = 1, max = 99, all = true } }, pos = "defense" })
      end
    end,
  }
end)
