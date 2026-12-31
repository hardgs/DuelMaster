-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47475363, "Drowning Mirror Force", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When an opponent's monster declares a direct attack: Shuffle all your opponent's Attack Position monsters into the Deck.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
