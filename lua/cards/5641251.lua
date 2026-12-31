-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5641251, "F.A. Dead Heat", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When an opponent's monster declares a direct attack: You can Special Summon 1 \"F.A.\" monster from your Deck. Dead Heat\" once per turn. Once per battle, if your \"F.A.\" monster battles an opponent's monster, before damage calculation: You can have both players roll a six-sided die. If your result is h",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 4, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
