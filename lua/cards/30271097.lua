-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30271097, "The Fallen & The Virtuous", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Branded\" and \"Dogmatika\" card.)\nActivate 1 of these effects; \u{25cf} Send 1 monster that mentions \"Fallen of Albaz\" from your Extra Deck to the GY, then target 1 face-up card on the field; destroy it.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "If you have an \"Ecclesia\" monster in your field or GY: Target 1 monster in eithe" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
