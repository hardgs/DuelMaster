-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20920083, "Scrum Force", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this card would be destroyed by card effect, you can destroy 1 card in your Spell & Trap Zone instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
