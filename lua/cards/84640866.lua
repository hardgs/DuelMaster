-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84640866, "Network Trap Hole", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "special_summoned",
    mandatory = true,
    description = "When your opponent Special Summons a monster(s) from the Main Deck or GY: Banish it face-down.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } }, faceDown = true })
    end,
  }
end)
