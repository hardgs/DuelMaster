-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82293134, "Heraldic Beast Leo", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase of the turn this card was Normal Summoned: Destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is sent to the Graveyard: Add 1 \"Heraldic Beast\" monster from your Deck to your hand, except \"Heraldic Beast Leo\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "heraldic beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
