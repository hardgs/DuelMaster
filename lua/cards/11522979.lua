-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11522979, "Number C69: Heraldry Crest of Horror", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack: You can destroy all cards your opponent controls.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
