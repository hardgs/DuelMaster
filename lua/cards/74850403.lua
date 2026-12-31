-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74850403, "Star Pendulumgraph", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot target Spellcaster-Type monsters you control with Spell Cards or effects. If a face-up \"Magician\" Pendulum Monster Card(s) leaves your Monster Zone or Pendulum Zone: Add 1 \"Magician\" Pendulum Monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "magician" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
