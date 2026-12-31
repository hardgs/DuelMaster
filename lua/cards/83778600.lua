-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83778600, "Foolish Revival", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 monster from your opponent's Graveyard, and Special Summon it in face-up Defense Position on your opponent's side of the field.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
