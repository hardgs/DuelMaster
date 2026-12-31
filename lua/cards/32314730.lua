-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32314730, "Koa'ki Meiru Crusader", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your End Phases, destroy this card unless you send 1 \"Iron Core of Koa'ki Meiru\" from your hand to the Graveyard or reveal 1 Beast-Warrior-Type monster in your hand.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card destroys an opponent's monster by battle, you can add 1 \"Koa'ki Meiru\" card from your Graveyard to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "koa'ki meiru" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
