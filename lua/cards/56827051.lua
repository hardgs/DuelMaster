-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56827051, "Ariel, Priestess of the Nekroz", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Tributed by a card effect: You can add 1 \"Nekroz\" monster from your Deck to your hand, except a Ritual Monster.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nekroz" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
