-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94183877, "Loptr, Shadow of the Generaider Bosses", function(c)
  c:continuous{
    range = { "monster" },
    description = "All \"Generaider\" monsters you control gain 1000 ATK/DEF during your opponent's turn only.",
    stat = { atk = 1000, def = 1000 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "generaider" }, kind = "monster" }, t, g) end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can Tribute 1 \"Generaider\" monster; Special Summon 1 Level 9 \"Generaider\" monster with a different name from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "generaider" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "generaider" }, kind = "monster", level = 9 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
