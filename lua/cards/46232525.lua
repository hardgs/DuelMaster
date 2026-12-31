-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46232525, "The Claw of Hermos", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is also always treated as \"Legendary Dragon Hermos\".)\nSend 1 monster from your hand or field to the GY, of the Type that is listed on a Fusion Monster that can only be Special Summoned with \"The Claw of Hermos\" (if that card is Set, reveal it), then Special Summon that Fusion Monster from",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
