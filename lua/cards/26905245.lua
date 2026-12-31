-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26905245, "Metal Reflect Slime", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Metal Reflect Slime",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Special Summon this card in Defense Position as an Effect Monster (Aqua/WATER/Level 10/ATK 0/DEF 3000). (This card is also still a Trap.) This card cannot attack.",
    props = { "cannot_attack" },
  }
end)
