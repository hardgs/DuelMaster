-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56510115, "Solfachord Symphony", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Apply these effects, in sequence, based on the number of face-up \"Solfachord\" Pendulum Monsters with different names in your Extra Deck.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "3+: \"Solfachord\" Pendulum Monsters you control gain ATK equal to their own Pendu", "5+: You can destroy 1 card your opponent controls, then if you have an odd Pendu", "7+: You can Special Summon 1 \"GranSolfachord\" monster from your Extra Deck." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 3 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "gransolfachord" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
