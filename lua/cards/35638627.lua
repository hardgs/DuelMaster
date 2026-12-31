-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35638627, "Worm Warlord", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot be Special Summoned. Negate the effects of Effect Monsters destroyed by battle with this card. If this card destroys an opponent's monster by battle, it can attack once again in a row.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
