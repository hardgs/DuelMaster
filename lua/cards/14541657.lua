-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14541657, "Twilight Ninja Shingetsu", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle and sent to the Graveyard, or if this card in your possession is destroyed by an opponent's card effect and sent to your Graveyard: You can add 1 \"Ninja\" monster from your Deck to your hand, except \"Twilight Ninja Shingetsu\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ninja" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
