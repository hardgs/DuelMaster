-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34664411, "Lucky Iron Axe", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this face-up card you control is destroyed by your opponent's card effect and sent to your Graveyard: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
