-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3171055, "Chain Dispel", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell/Trap Card is activated: Destroy all cards in the controller's Deck with the same name as the activated card.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
