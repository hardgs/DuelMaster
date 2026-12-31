-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92534075, "Magical Musket - Fiendish Deal", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "\"Magical Musket\" monsters you control cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in your possession is sent to your GY by an opponent's card effect: You can add 1 \"Magical Musket\" card from your Deck or GY to your hand, except \"Magical Musket - Fiendish Deal\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "magical musket" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
