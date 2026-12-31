-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1157683, "Cyberdark Invasion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can activate 1 of these effects; \u{25cf} Target 1 \"Cyberdark\" Effect Monster you control; equip 1 Dragon or Machine monster from either GY to it as an Equip Spell that gives it 1000 ATK.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send 1 Equip Card you control equipped to a Machine monster to the GY; destroy 1" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Machine", kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
