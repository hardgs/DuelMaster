-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4638410, "Tyrant's Temper", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 monster to activate this card. All face-up monsters on the field that you own are unaffected by other Trap Cards.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
