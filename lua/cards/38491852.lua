-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38491852, "Vaalmonica Invitare", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Apply 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Vaalmonica\" monster from your Deck, also for the rest of this ", "If you control a non-Pendulum \"Vaalmonica\" monster, take 2 \"Vaalmonica\" Pendulum" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vaalmonica" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
