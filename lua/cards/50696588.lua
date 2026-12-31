-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50696588, "Dai Dance", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Choose 1 opponent's unused Main Monster Zone; if your opponent would Normal or Special Summon a monster to their Main Monster Zone, and the chosen zone can be used, they must use that zone. (They cannot Summon multiple monsters to their Main Monster Zones while this effect is applied.) This effect a",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
