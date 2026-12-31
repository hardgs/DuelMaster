-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81035362, "Fiendish Rhino Warrior", function(c)
  c:continuous{
    range = { "monster" },
    description = "Fiend monsters you control, except \"Fiendish Rhino Warrior\", cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "fiendish rhino warrior" }, race = "Warrior", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can send 1 Fiend monster from your Deck to the GY, except \"Fiendish Rhino Warrior\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Fiend", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
