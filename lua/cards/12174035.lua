-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12174035, "Hydro Pressure Cannon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a Level 3 or lower WATER monster. If it destroys an opponent's monster by battle, send 1 random card in your opponent's hand to the Graveyard.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { attribute = "WATER", kind = "monster", levelMax = 3 } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
