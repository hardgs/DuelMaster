-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75771170, "Arahime the Manifested Mikanko", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, also your opponent takes any battle damage you would have taken from battles involving this card.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have this card in your hand or GY, and another \"Mikanko\" card in your GY: You can target 1 face-up monster on the field; equip this card to it as an Equip Spell.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase, while this card is equipped to a monster: You can return this card and the equipped monster to the hand.",
    condition = function(g) return g:flag(g.card, "equip") ~= nil end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
