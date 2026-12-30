-- GENERATED from src/game/scripts/gen/99597615.js (scripts/generate-effect-scripts.js) by scripts/js2lua.mjs - do not edit
-- effect parsed from the printed text (auto-target/approximations where needed).
card(99597615, "Malevolent Nuzzler", function(c)
  c:activate{
    description = "Equip to 1 face-up monster. It gains 700 ATK. When sent from the field to the GY: pay 500 LP; place this card on top of the Deck.",
    condition = function(g) return g:cards({ player = "both", location = "monster", faceUp = true }).some(function(h) return true end) end,
    operation = function(g)
      local ts = g:selectCards({ from = g:cards({ player = "both", location = "monster", faceUp = true, filter = function(h) return true end }), min = 1, max = 1, title = "Select 1 monster to equip" })
      if truthy(#ts) then
        g:setFlag(g.card, "equip", ts[1].uid)
      else
        g:destroy(g.card)
      end
    end,
  }
  c:continuous{
    range = { "spell" },
    stat = { atk = 700, def = 0 },
    appliesTo = function(g, t) return (t.uid == g:flag(g.card, "equip")) end,
    description = "It gains 700 ATK.",
  }
  c:trigger{
    event = "left_field",
    range = { "spell" },
    mandatory = true,
    condition = function(g) return (truthy(g.event.card) and ((g.event.card.uid == g:flag(g.card, "equip")))) end,
    operation = function(g)
      g:destroy(g.card)
    end,
  }
  c:trigger{
    event = "sent_to_grave",
    range = { "grave" },
    mandatory = true,
    condition = function(g) return ((g.event.card == g.card) and (g.event.from == "spell")) end,
    operation = function(g)
      if (g:lp(g.player) > 500) then
        g:damage(g.player, 500, { reason = "cost" })
        g:toDeck(g.card, { position = "top" })
      end
    end,
  }
end)
