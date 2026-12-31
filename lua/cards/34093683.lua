-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34093683, "Revendread Executor", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Ritual Summoned card is destroyed by battle, or is destroyed by an opponent's card effect while in its owner's Monster Zone: You can add 1 \"Vendread\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vendread" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
