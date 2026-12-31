-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29354228, "Dogmatika Encounter", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} Special Summon 1 \"Dogmatika\" monster or \"Fallen of Albaz\" from your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add to your hand or Special Summon 1 \"Dogmatika\" monster or \"Fallen of Albaz\" fr" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "dogmatika", "fallen of albaz" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
