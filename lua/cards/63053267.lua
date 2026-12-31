-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63053267, "Nagel's Protection", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "\"Tindangle\" monsters in your Main Monster Zones cannot be destroyed by battle or your opponent's card effects.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY and discard 1 \"Tindangle\" card; add 1 \"Nagel's Protection\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "tindangle" } } }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nagel's protection" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
