-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23499963, "Springans Watch", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Great Sand Sea - Gold Golgonda\" from your Deck to your hand. If \"Great Sand Sea - Gold Golgonda\" is in your Field Zone, you can apply this effect instead.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Springans\" monster from your Deck to your hand, and if you do, send 1 \"Sp" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "springans" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "springans" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
