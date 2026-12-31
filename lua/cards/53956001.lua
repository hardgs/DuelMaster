-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53956001, "The Weather Cloudy Canvas", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "\"The Weather\" Effect Monsters in your Main Monster Zones of this card's column and its adjacent columns gain this effect.\n\u{25cf} You can banish this card, then target 1 face-up monster on the field (except during the Damage Step) (Quick Effect); halve its current ATK for the rest of this turn, but it can",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
