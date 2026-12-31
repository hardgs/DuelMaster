-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43266500, "Sun God Domination", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"The Winged Dragon of Ra\" monster is on the field: Apply these effects in sequence.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 monster from each GY to your field.", "If \"The Winged Dragon of Ra\" is on the field, take control of all monsters your " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, who = "me" })
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
