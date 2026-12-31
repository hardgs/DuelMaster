-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36458063, "Witch's Strike", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If your opponent negates the Normal or Special Summon of a monster(s), or the activation of a card or effect: Destroy all cards your opponent controls and in their hand.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
