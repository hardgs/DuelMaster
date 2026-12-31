-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5728014, "A Rival Appears!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Select 1 face-up monster your opponent controls. Special Summon 1 monster from your hand that has the same Level as the selected monster.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
