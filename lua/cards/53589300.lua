-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53589300, "Nerva the Power Patron of Creation", function(c)
  c:continuous{
    range = { "monster" },
    description = "While a card is in the Field Zone, this card cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when you activate an \"Artmage\" monster's effect (Quick Effect): You can make the activated effect become \"Destroy all cards your opponent controls\".",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
