-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93671934, "Morale Boost", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a player equips an Equip Spell Card, increase the Life Points of the controller of that Equip Spell Card by 1000 points. Each time an Equip Spell Card is removed from the field, the controller of that Equip Spell Card takes 1000 points of damage.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
