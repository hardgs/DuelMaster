-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69868555, "Ruins of the Divine Dragon Lords", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If a monster(s) is Special Summoned, except from the GY while you control a Level 7 or 8 Dragon monster: Negate that face-up Special Summoned monster(s)'s effects until the end of this turn (even if this card leaves the field).",
    condition = function(g) return true end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 other face-up card you control to the GY; Special Summon 1 \"Dragon Lord Token\" (Dragon/LIGHT/Level 1/ATK 0/DEF 0).",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Dragon Lord", atk = 0, def = 0, level = 1, attribute = "LIGHT" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "If this card is in your GY: You can send 1 Level 7 or 8 Dragon monster from your hand or face-up field to the GY; add this card to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
