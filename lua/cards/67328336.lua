-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67328336, "Meklord Fortress", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "\"Meklord Emperor\" monsters you control cannot be targeted by the effects of Synchro Monsters.",
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card on the field is destroyed and sent to the Graveyard: You can add 1 \"Meklord Emperor\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "meklord emperor" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
