-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9989792, "Triamid Fortress", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All Rock-Type monsters on the field gain 500 DEF. \"Triamid\" monsters on the field cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this face-up card in the Field Zone is sent to the Graveyard: You can target 1 \"Triamid\" monster in your Graveyard; add it to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "triamid" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
