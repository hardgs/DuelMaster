-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16437822, "Flint Missile", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Destroy 1 monster equipped with \"Flint\". You can return this card to your Deck instead of sending it to the Graveyard after it resolves.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "flint" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
