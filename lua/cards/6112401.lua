-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6112401, "At One With the Sword", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "At One With the Sword",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Activate while the only monster you control is 1 face-up \"X-Saber\" monster. Equip this card to that monster. It gains 800 ATK. If it destroys your opponent's monster by battle, draw 1 card.",
    stat = { atk = 800 },
  }
end)
