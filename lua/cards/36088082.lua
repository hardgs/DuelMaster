-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36088082, "Bull Blader", function(c)
  c:ignition{
    range = { "monster" },
    description = "When an attack is declared involving this card and an opponent's monster: You can activate this effect; during this battle involving this monster, neither player takes any battle damage, also destroy the opponent's monster after damage calculation.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
