-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77456448, "Spell Shattering Sword", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} Destroy all face-up Spells your opponent controls.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 face-up monster your opponent controls; show 1 \"Light and Darkness Ritu" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", value = 0 })
      end
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in its owner's possession is destroyed by an opponent's card: You can destroy 1 card in your opponent's hand (at random) or their field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
