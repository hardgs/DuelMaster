-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30502181, "Lightsworn Sabre", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a \"Lightsworn\" monster. It gains 700 ATK.",
    stat = { atk = 700 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is sent from your Deck to the Graveyard: You can target 1 \"Lightsworn\" monster you control; equip this card to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "lightsworn" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
