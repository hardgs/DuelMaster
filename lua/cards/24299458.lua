-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24299458, "Forbidden Droplet", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Send any number of other cards from your hand and/or field to the GY; choose that many Effect Monsters your opponent controls, and until the end of this turn, their ATK is halved, also their effects are negated. In response to this card's activation, your opponent cannot activate cards, or the effec",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
