-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44364077, "Performapal Salutiger", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can add 1 \"Performapal\" Pendulum Monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "performapal" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
