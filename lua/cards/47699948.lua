-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47699948, "Synchro Dilemma", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of the following effects; \u{25cf} Send 1 \"Synchron\" monster from your hand or face-up field to the GY; Special Summon 1 monster from your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 other card you control; destroy it, and if you do, Special Summon 1 \"Sy" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "field", who = "me", filter = { excludeSelf = true } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "synchron" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
