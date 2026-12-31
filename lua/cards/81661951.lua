-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81661951, "Dragunity Militum", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can select 1 \"Dragunity\" card in your Spell & Trap Card Zone, and Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
