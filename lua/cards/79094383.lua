-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79094383, "Cipher Etranger", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is in your hand or Graveyard: You can target 1 \"Cipher\" Xyz Monster you control; attach this card to it as an Xyz Material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "cipher" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is sent to the Graveyard: You can add 1 \"Cipher\" Spell/Trap Card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "cipher" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
