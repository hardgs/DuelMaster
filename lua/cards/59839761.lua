-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59839761, "Delta Crow - Anti Reverse", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control a \"Blackwing\" monster: Destroy all face-down Spells and Traps your opponent controls. If you control exactly 3 \"Blackwing\" monsters, you can activate this card from your hand.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { faceUp = false }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
