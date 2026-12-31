-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36560997, "Core Overclock", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All face-up \"Koa'ki Meiru\" monsters you control gain 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "koa'ki meiru" }, kind = "monster", faceUp = true }, t, g) end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, you can discard 1 \"Iron Core of Koa'ki Meiru\" to have all face-up \"Koa'ki Meiru\" monsters you control gain 1000 ATK, until the End Phase.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { " to have all face-up " }, kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
