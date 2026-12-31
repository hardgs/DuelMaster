-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88757791, "Dharma-Eye Magician", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can reveal 1 Pendulum Monster in your hand, then target 1 \"Magician\" card in your Pendulum Zone; that target's Pendulum Scale becomes the same as the revealed Pendulum Monster's, until the end of this turn (even if this card leaves the field).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "magician" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
