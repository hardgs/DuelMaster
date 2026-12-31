-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29650040, "Solfachord Harmonia", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects; \u{25cf} Add 1 face-up \"Solfachord\" Pendulum Monster from your Extra Deck to your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Increase the Pendulum Scale of 1 \"Solfachord\" card in your Pendulum Zone by its ", "If you control \"Solfachord\" Pendulum Monster Cards with at least 3 different eve" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
