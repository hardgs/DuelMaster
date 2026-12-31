-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89810518, "Reptilianne Medusa", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Send 1 card from your hand to the Graveyard and select 1 face-up monster your opponent controls. The ATK of the selected monster becomes 0, and it cannot change its battle position.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
