-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35546670, "World Legacy Scars", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Mekk-Knight\" monsters on the field gain 300 ATK/DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return kit.matches({ names = { "mekk-knight" }, kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 \"Mekk-Knight\" monster or 1 \"World Legacy\" card; draw 1 card. You can banish 8 \"Mekk-Knight\" monsters with different names from your GY and/or face-up from your field; send your opponent's entire hand and Extra Deck to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "mekk-knight", "world legacy" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "mekk-knight" }, kind = "monster", faceUp = true }, n = { min = 8, max = 8 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = { "extra", "deck", "hand" }, filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
