-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64491754, "Elfnotes: Welcome Home", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "The monster in your center Main Monster Zone cannot be destroyed by card effects. You can send 1 monster from your hand or field to the GY; Special Summon 1 \"Elfnote\" monster with a different original Attribute from your Deck in Defense Position, also you cannot Special Summon from the Extra Deck fo",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "elfnote" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
