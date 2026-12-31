-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13955608, "Stronghold the Moving Fortress", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Stronghold the Moving Fortress",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Special Summon this card in Defense Position as an Effect Monster (Machine/EARTH/Level 4/ATK 0/DEF 2000). (This card is also still a Trap.) While you control \"Green Gadget\", \"Red Gadget\", and \"Yellow Gadget\", this card gains 3000 ATK.",
    stat = { atk = 3000 },
  }
end)
