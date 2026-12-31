-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20057949, "Inherited Fortune", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate during the turn a face-up \"Fortune Lady\" monster you control was destroyed. Special Summon up to 2 \"Fortune Lady\" monsters from your hand during your next Standby Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "fortune lady" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
