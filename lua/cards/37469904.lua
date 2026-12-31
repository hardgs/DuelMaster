-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37469904, "Duelist Alliance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If there is a card in the Pendulum Zone: Add 1 \"Pendulum\" Pendulum Monster or \"Pendulum\" Spell/Trap from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "pendulum" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
