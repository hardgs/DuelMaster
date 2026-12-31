-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13316346, "Boot-Up Soldier - Dread Dynamo", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control a \"Gadget\" monster, this card gains 2000 ATK.",
    stat = { atk = 2000 },
  }
end)
