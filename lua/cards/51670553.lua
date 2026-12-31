-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51670553, "Soul Devouring Bamboo Sword", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 monster equipped with a \"Bamboo Sword\" Equip Spell Card. If it inflicts Battle Damage to your opponent while equipped with a \"Bamboo Sword\" card, they skip their next Draw Phase. Destroy this card during your second Standby Phase after activation.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
