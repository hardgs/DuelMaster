-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56921677, "Heraldic Beast Basilisk", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "After damage calculation: Destroy any opponent's monster that battles this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
