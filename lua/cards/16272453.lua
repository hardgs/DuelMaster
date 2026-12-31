-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16272453, "Armor Ninjitsu Art of Alchemy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control a \"Ninjitsu Art\" card: Destroy as many other \"Ninjitsu Art\" cards you control as possible, then draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "ninjitsu art" }, excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
