-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42632209, "Geomathmech Final Sigma", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by card effects, except \"Mathmech\" cards, while in the Extra Monster Zone.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle, or if this card in its owner's possession is destroyed by an opponent's card effect: You can add 1 \"Mathmech\" card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mathmech" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
