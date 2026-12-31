-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97227123, "Return of the Duelist", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an Xyz Monster is on the field or in either GY: Add 1 Equip Spell from your Deck or GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
